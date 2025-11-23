From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cecdaemon: init at 1.0.0-unstable-2025-11-12
Date: Sun, 23 Nov 2025 22:14:04 +0000
Message-ID: <464399.patch.56897c02a6da@nixpkgs.nixlore.dev>
In-Reply-To: <464399@nixpkgs.nixlore.dev>
References: <464399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464399/commits/56897c02a6daea6f8447870d1de62542f03fb2c3
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cecdaemon/package.nix         |  54 +++++++++
 ...t-initialize-uinput-unless-necessary.patch |  40 ++++++
 .../fix-a-few-bugs-with-config-parsing.patch  | 114 ++++++++++++++++++
 .../fix-confusing-logging-message.patch       |  31 +++++
 4 files changed, 239 insertions(+)
 create mode 100644 pkgs/by-name/ce/cecdaemon/package.nix
 create mode 100644 pkgs/by-name/ce/cecdaemon/patches/dont-initialize-uinput-unless-necessary.patch
 create mode 100644 pkgs/by-name/ce/cecdaemon/patches/fix-a-few-bugs-with-config-parsing.patch
 create mode 100644 pkgs/by-name/ce/cecdaemon/patches/fix-confusing-logging-message.patch

diff --git a/pkgs/by-name/ce/cecdaemon/package.nix b/pkgs/by-name/ce/cecdaemon/package.nix
new file mode 100644
index 000000000000..2194ff8e7b0c
--- /dev/null
+++ b/pkgs/by-name/ce/cecdaemon/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  fetchpatch,
+}:
+
+python3.pkgs.buildPythonApplication {
+  pname = "cecdaemon";
+  version = "1.0.0-unstable-2025-11-12";
+  pyproject = true;
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "simons-public";
+    repo = "cecdaemon";
+    rev = "ac6d1d9edeca4a79dfdfdad1edc8976f3f14c4dd";
+    hash = "sha256-WGKtOvmWWqKbulCA8hSmNoL/NwJqE6VW8JbcOiKWG04=";
+  };
+
+  patches = [
+    # https://github.com/simons-public/cecdaemon/pull/8
+    ./patches/fix-confusing-logging-message.patch
+
+    # https://github.com/simons-public/cecdaemon/pull/9
+    ./patches/dont-initialize-uinput-unless-necessary.patch
+
+    # https://github.com/simons-public/cecdaemon/pull/11
+    ./patches/fix-a-few-bugs-with-config-parsing.patch
+  ];
+
+  build-system = [
+    python3.pkgs.setuptools
+  ];
+
+  dependencies = with python3.pkgs; [
+    cec
+    python-uinput
+    pyudev
+  ];
+
+  pythonImportsCheck = [
+    "cecdaemon"
+  ];
+
+  meta = {
+    description = "CEC Daemon for linux media centers";
+    homepage = "https://github.com/simons-public/cecdaemon";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ jfly ];
+    mainProgram = "cecdaemon";
+  };
+}
diff --git a/pkgs/by-name/ce/cecdaemon/patches/dont-initialize-uinput-unless-necessary.patch b/pkgs/by-name/ce/cecdaemon/patches/dont-initialize-uinput-unless-necessary.patch
new file mode 100644
index 000000000000..96c07f2c2e29
--- /dev/null
+++ b/pkgs/by-name/ce/cecdaemon/patches/dont-initialize-uinput-unless-necessary.patch
@@ -0,0 +1,40 @@
+commit 6c200844eb5a4c210a24468e896cf1e1dc175b22
+Author:     Jeremy Fleischman <jeremyfleischman@gmail.com>
+AuthorDate: Sun Nov 23 12:14:14 2025 -0800
+Commit:     Jeremy Fleischman <jeremyfleischman@gmail.com>
+CommitDate: Sun Mar 15 10:28:09 2026 -0700
+
+    Don't initialize `uinput` unless it's necessary
+    
+    I'm only using `cecdaemon` to run commands, not to send keypresses via
+    `uinput`. I'd like to avoid initializing `uinput` because it's a bit
+    tricky to set up:
+    
+    1. It requires the user I'm running `cecdaemon` under to have permissions it
+       doesn't currently have.
+    2. It requires my system to have loaded the `uinput` kernel module,
+       which doesn't actually happen on my device. See
+       https://github.com/pyinput/python-uinput/issues/9#issuecomment-3568271848
+       for more details.
+    
+    While I could fix both of these issues, this is such a minor change to
+    `cecdaemon`, I thought it would be an acceptable change.
+
+diff --git a/cecdaemon/remote.py b/cecdaemon/remote.py
+index 49304cb..5fa4513 100644
+--- a/cecdaemon/remote.py
++++ b/cecdaemon/remote.py
+@@ -41,7 +41,12 @@ def __init__(self, cec=None, keymap=None):
+         #pylint: disable=W0612
+         for key, value in self.keymap.items():
+             devicekeys.append(getattr(uinput, value))
+-        self.device = uinput.Device(devicekeys)
++
++        # Avoid initializing uinput if the user doesn't need it (it can
++        # require special permissions the user may not even have).
++        if len(devicekeys) > 0:
++            self.device = uinput.Device(devicekeys)
++
+         logging.info('Remote initialized')
+ 
+     def eventrouter(self, event, key, state):
diff --git a/pkgs/by-name/ce/cecdaemon/patches/fix-a-few-bugs-with-config-parsing.patch b/pkgs/by-name/ce/cecdaemon/patches/fix-a-few-bugs-with-config-parsing.patch
new file mode 100644
index 000000000000..bb765c2abb2e
--- /dev/null
+++ b/pkgs/by-name/ce/cecdaemon/patches/fix-a-few-bugs-with-config-parsing.patch
@@ -0,0 +1,114 @@
+commit 06c467827da0e50922be6de87440eee0540140ed
+Author:     Jeremy Fleischman <jeremyfleischman@gmail.com>
+AuthorDate: Sun Nov 23 13:20:10 2025 -0800
+Commit:     Jeremy Fleischman <jeremyfleischman@gmail.com>
+CommitDate: Sun Nov 23 13:25:59 2025 -0800
+
+    Fix a few bugs with config parsing
+    
+    All these `AttributeError`s weren't actually working, I get `KeyError`
+    instead:
+    
+    ```
+    Python 3.12.11 (main, Jun  3 2025, 15:41:47) [GCC 14.3.0] on linux
+    Type "help", "copyright", "credits" or "license" for more information.
+    >>> import configparser
+    >>> conf = configparser.ConfigParser()
+    >>> conf['tv']
+    Traceback (most recent call last):
+      File "<stdin>", line 1, in <module>
+      File "/nix/store/qlz1jypzdb320jp0ci0igxg2ghf0974d-python3-3.12.11/lib/python3.12/configparser.py", line 941, in __getitem__
+        raise KeyError(key)
+    KeyError: 'tv'
+    ```
+    
+    Perhaps this changed in some version of Python? I opted to write
+    explicit `if 'tv' in conf:` style guards instead. I would have used `conf.get('tv',
+    None)`, but the `ConfigParser` api unfortunately is not exactly like
+    python dicts.
+    
+    I also fixed a confusing error that would happen if the given config
+    file did not exist. We'd initialize `conf` to `None`, and then go on to
+    crash trying to read attributes of the now-`None` `conf`. Now we log a
+    warning and carry on.
+
+diff --git a/cecdaemon/cecdaemon.py b/cecdaemon/cecdaemon.py
+index f7665ef..88a39a7 100644
+--- a/cecdaemon/cecdaemon.py
++++ b/cecdaemon/cecdaemon.py
+@@ -29,48 +29,46 @@ def __init__(self):
+         cec_init()
+         logging.info('CEC Initialized')
+ 
++        conf = ConfigParser()
+         if os.path.isfile(self.args.conffile):
+-            conf = ConfigParser()
+             logging.info('Using config file %s', self.args.conffile)
+             conf.read(self.args.conffile)
+         else:
+-            logging.warning('Config file not found')
+-            conf = None
+-
+-        try:
+-            tvconf = conf._sections['tv']
+-            television = Tv(cec, tvconf)
+-        except AttributeError:
+-            television = Tv(cec, None)
+-
+-        try:
+-            triggerconf = conf._sections['triggers']
+-            trigger = Trigger(cec, triggerconf)
+-        except AttributeError:
++            logging.warning('Config file not found: %s', self.args.conffile)
++
++        if 'tv' in conf:
++            tvconf = conf['tv']
++            Tv(cec, tvconf)
++        else:
++            Tv(cec, None)
++
++        if 'triggers' in conf:
++            triggerconf = conf['triggers']
++            Trigger(cec, triggerconf)
++        else:
+             logging.warning(
+                 'No triggers section found in config, triggers disabled')
+ 
+-        try:
+-            keymap = conf._sections['keymap']
++        if 'keymap' in conf:
++            keymap = conf['keymap']
+             remote = Remote(cec, keymap)
+-        except AttributeError:
++        else:
+             remote = Remote(cec, None)
+ 
+-        if conf is not None:
+-            for name in [x for x in conf.sections() if x[:4] == 'cmd_']:
+-                logging.debug('Creating callback for %s', name)
++        for name in [x for x in conf.sections() if x[:4] == 'cmd_']:
++            logging.debug('Creating callback for %s', name)
+ 
+-                try:
+-                    cmd = conf[name]['command']
+-                    htime = conf[name]['holdtime']
+-                    key = conf[name]['key']
++            try:
++                cmd = conf[name]['command']
++                htime = conf[name]['holdtime']
++                key = conf[name]['key']
+ 
+-                    callback = (CustomCommand(cmd, htime))
+-                    remote.add_callback(callback.run_command, int(key))
++                callback = (CustomCommand(cmd, htime))
++                remote.add_callback(callback.run_command, int(key))
+ 
+-                except AttributeError:
+-                    logging.warning(
+-                        'Callback for %s not created, check format', name)
++            except AttributeError:
++                logging.warning(
++                    'Callback for %s not created, check format', name)
+ 
+     def _setup_logging(self):
+         """ Configure logging
diff --git a/pkgs/by-name/ce/cecdaemon/patches/fix-confusing-logging-message.patch b/pkgs/by-name/ce/cecdaemon/patches/fix-confusing-logging-message.patch
new file mode 100644
index 000000000000..3eacaf30ed9f
--- /dev/null
+++ b/pkgs/by-name/ce/cecdaemon/patches/fix-confusing-logging-message.patch
@@ -0,0 +1,31 @@
+commit 7d6c889b33bd5f5a2b230d4634445acfa21c4969
+Author:     Jeremy Fleischman <jeremyfleischman@gmail.com>
+AuthorDate: Sun Nov 23 12:13:06 2025 -0800
+Commit:     Jeremy Fleischman <jeremyfleischman@gmail.com>
+CommitDate: Sun Nov 23 12:13:06 2025 -0800
+
+    Fix confusing logging message
+    
+    The previous behavior would *always* log "running command", even if the
+    holdtime had not yet passed.
+
+diff --git a/cecdaemon/custom_cmd.py b/cecdaemon/custom_cmd.py
+index ff41347..f4854a1 100644
+--- a/cecdaemon/custom_cmd.py
++++ b/cecdaemon/custom_cmd.py
+@@ -23,11 +23,14 @@ def run_command(self, key, state):
+         :str key: the key pressed
+         :int state: the time key was pressed in ms
+         """
+-        logging.info('running command: %s', self.command)
+         try:
+             if state >= int(self.holdtime):
++                logging.info('running command: %s', self.command)
+                 cmd = Popen(self.command.split(), stdout=PIPE, stderr=STDOUT)
+                 output, _ = cmd.communicate()
+                 logging.debug(str(output))
++            else:
++                logging.info('not running command: %s, as not enough time has passed (%s >= %s)', self.command, state, int(self.holdtime))
++
+         except OSError:
+             logging.warning('failed to run custom command for key %s', key)
