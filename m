From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/33] qubes-core-admin: init at 4.3.6
Date: Wed, 11 Sep 2024 15:55:31 +0000
Message-ID: <341215.patch.c768b80e754c@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215/commits/c768b80e754c6e615db7a0e6b05993abadd90a3b
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-refactor-use-mutable-systemd.patch   |  37 +++
 .../0002-fix-broken-qvm-device-symlinks.patch |  31 ++
 .../0003-refactor-template-paths.patch        | 267 ++++++++++++++++++
 .../0004-fix-fixup-paths.patch                | 178 ++++++++++++
 ...0005-fix-data_percent-might-be-empty.patch |  56 ++++
 .../0006-fix-python-prefix-arg.patch          |  25 ++
 .../qubes-core-admin/default.nix              | 171 +++++++++++
 7 files changed, 765 insertions(+)
 create mode 100644 pkgs/development/python-modules/qubes-core-admin/0001-refactor-use-mutable-systemd.patch
 create mode 100644 pkgs/development/python-modules/qubes-core-admin/0002-fix-broken-qvm-device-symlinks.patch
 create mode 100644 pkgs/development/python-modules/qubes-core-admin/0003-refactor-template-paths.patch
 create mode 100644 pkgs/development/python-modules/qubes-core-admin/0004-fix-fixup-paths.patch
 create mode 100644 pkgs/development/python-modules/qubes-core-admin/0005-fix-data_percent-might-be-empty.patch
 create mode 100644 pkgs/development/python-modules/qubes-core-admin/0006-fix-python-prefix-arg.patch
 create mode 100644 pkgs/development/python-modules/qubes-core-admin/default.nix

diff --git a/pkgs/development/python-modules/qubes-core-admin/0001-refactor-use-mutable-systemd.patch b/pkgs/development/python-modules/qubes-core-admin/0001-refactor-use-mutable-systemd.patch
new file mode 100644
index 000000000000..fcd94f746a11
--- /dev/null
+++ b/pkgs/development/python-modules/qubes-core-admin/0001-refactor-use-mutable-systemd.patch
@@ -0,0 +1,37 @@
+From f116903e1b0763f3f2a137642088e261ada8feee Mon Sep 17 00:00:00 2001
+From: Yaroslav Bolyukin <iam@lach.pw>
+Date: Mon, 16 Sep 2024 18:54:00 +0200
+Subject: [PATCH 1/6] refactor: use mutable systemd
+
+---
+ qubes/vm/qubesvm.py | 11 ++++++-----
+ 1 file changed, 6 insertions(+), 5 deletions(-)
+
+diff --git a/qubes/vm/qubesvm.py b/qubes/vm/qubesvm.py
+index fa7fd3ec..49b2540d 100644
+--- a/qubes/vm/qubesvm.py
++++ b/qubes/vm/qubesvm.py
+@@ -1066,14 +1066,15 @@ class QubesVM(qubes.vm.mix.net.NetVMMixin, qubes.vm.BaseVM):
+         # workaround https://bugzilla.redhat.com/show_bug.cgi?id=1181922
+         if newvalue:
+             retcode = subprocess.call(
+-                ["sudo", "ln", "-sf",
+-                 "/usr/lib/systemd/system/qubes-vm@.service",
+-                 "/etc/systemd/system/multi-user.target.wants/qubes-vm@"
++                ["ln", "-sf",
++                 "/etc/systemd/system/qubes-vm@.service",
++                 "/etc/systemd-mutable/system/multi-user.target.wants/qubes-vm@"
+                  "{}.service".format(self.name)])
+         else:
+             retcode = subprocess.call(
+-                ['sudo', 'systemctl', 'disable',
+-                 'qubes-vm@{}.service'.format(self.name)])
++                ["rm", "-f",
++                 "/etc/systemd-mutable/system/multi-user.target.wants/qubes-vm@"
++                 "{}.service".format(self.name)])
+         if retcode:
+             raise qubes.exc.QubesException(
+                 'Failed to set autostart for VM in systemd')
+-- 
+2.45.2
+
diff --git a/pkgs/development/python-modules/qubes-core-admin/0002-fix-broken-qvm-device-symlinks.patch b/pkgs/development/python-modules/qubes-core-admin/0002-fix-broken-qvm-device-symlinks.patch
new file mode 100644
index 000000000000..6e4a12d3bf0b
--- /dev/null
+++ b/pkgs/development/python-modules/qubes-core-admin/0002-fix-broken-qvm-device-symlinks.patch
@@ -0,0 +1,31 @@
+From dadc0d427eddaf49a6b213e7345c86e81a9c84e7 Mon Sep 17 00:00:00 2001
+From: Yaroslav Bolyukin <iam@lach.pw>
+Date: Mon, 16 Sep 2024 18:54:05 +0200
+Subject: [PATCH 2/6] fix: broken qvm-device symlinks
+
+---
+ Makefile | 8 +-------
+ 1 file changed, 1 insertion(+), 7 deletions(-)
+
+diff --git a/Makefile b/Makefile
+index 7a410ade..89cc36fc 100644
+--- a/Makefile
++++ b/Makefile
+@@ -179,13 +179,7 @@ ifeq ($(OS),Linux)
+ 	$(MAKE) install -C linux/system-config
+ endif
+ 	$(PYTHON) setup.py install -O1 --skip-build --root $(DESTDIR)
+-	ln -sf qvm-device $(DESTDIR)/usr/bin/qvm-block
+-	ln -sf qvm-device $(DESTDIR)/usr/bin/qvm-pci
+-	ln -sf qvm-device $(DESTDIR)/usr/bin/qvm-usb
+-	install -d $(DESTDIR)/usr/share/man/man1
+-	ln -sf qvm-device.1.gz $(DESTDIR)/usr/share/man/man1/qvm-block.1.gz
+-	ln -sf qvm-device.1.gz $(DESTDIR)/usr/share/man/man1/qvm-pci.1.gz
+-	ln -sf qvm-device.1.gz $(DESTDIR)/usr/share/man/man1/qvm-usb.1.gz
++	# skipping qvm-device symlink installation, qvm-device is a binary in qubes-core-admin-client, not in qubes-core-admin!
+ 	$(MAKE) install -C relaxng
+ 	mkdir -p $(DESTDIR)/etc/qubes
+ ifeq ($(BACKEND_VMM),xen)
+-- 
+2.45.2
+
diff --git a/pkgs/development/python-modules/qubes-core-admin/0003-refactor-template-paths.patch b/pkgs/development/python-modules/qubes-core-admin/0003-refactor-template-paths.patch
new file mode 100644
index 000000000000..f20b28cb6d99
--- /dev/null
+++ b/pkgs/development/python-modules/qubes-core-admin/0003-refactor-template-paths.patch
@@ -0,0 +1,267 @@
+From 6dd10e7dcb2406958ec7407d4cd34aee9639e223 Mon Sep 17 00:00:00 2001
+From: Yaroslav Bolyukin <iam@lach.pw>
+Date: Mon, 16 Sep 2024 18:54:09 +0200
+Subject: [PATCH 3/6] refactor: template paths
+
+---
+ linux/aux-tools/startup-misc.sh              | 4 ++--
+ linux/systemd/qubes-core.service             | 6 +++---
+ linux/systemd/qubes-qmemman.service          | 2 +-
+ linux/systemd/qubes-reload-firewall@.service | 4 ++--
+ linux/systemd/qubes-vm@.service              | 2 +-
+ linux/systemd/qubesd.service                 | 2 +-
+ qubes-rpc/qubes.FeaturesRequest              | 2 +-
+ qubes-rpc/qubes.GetDate                      | 2 +-
+ qubes-rpc/qubes.NotifyTools                  | 2 +-
+ qubes-rpc/qubes.NotifyUpdates                | 2 +-
+ qubes/app.py                                 | 2 +-
+ qubes/config.py                              | 8 ++++----
+ qubes/device_protocol.py                     | 2 +-
+ qubes/ext/pci.py                             | 2 +-
+ qubes/storage/file.py                        | 4 ++--
+ qubes/vm/qubesvm.py                          | 3 +++
+ templates/libvirt/xen.xml                    | 4 ++--
+ 17 files changed, 28 insertions(+), 25 deletions(-)
+
+diff --git a/linux/aux-tools/startup-misc.sh b/linux/aux-tools/startup-misc.sh
+index 03822727..6a282fe5 100755
+--- a/linux/aux-tools/startup-misc.sh
++++ b/linux/aux-tools/startup-misc.sh
+@@ -2,14 +2,14 @@
+ 
+ # Misc dom0 startup setup
+ 
+-/usr/lib/qubes/fix-dir-perms.sh
++%out%/lib/qubes/fix-dir-perms.sh
+ DOM0_MAXMEM=$(/usr/sbin/xl list 0 | tail -1 | awk '{ print $3 }')
+ xenstore-write /local/domain/0/memory/static-max $[ $DOM0_MAXMEM * 1024 ]
+ 
+ xl sched-credit -d 0 -w 2000
+ cp /var/lib/qubes/qubes.xml /var/lib/qubes/backup/qubes-$(date +%F-%T).xml
+ 
+-/usr/lib/qubes/cleanup-dispvms
++%out%/lib/qubes/cleanup-dispvms
+ 
+ if [ -e /sys/module/grant_table/parameters/free_per_iteration ]; then
+     echo 1000 > /sys/module/grant_table/parameters/free_per_iteration
+diff --git a/linux/systemd/qubes-core.service b/linux/systemd/qubes-core.service
+index 34ce40fd..0239d420 100644
+--- a/linux/systemd/qubes-core.service
++++ b/linux/systemd/qubes-core.service
+@@ -9,11 +9,11 @@ StandardOutput=syslog
+ RemainAfterExit=yes
+ # Needed to avoid rebooting before all VMs have shut down.
+ TimeoutStopSec=180
+-ExecStart=/usr/lib/qubes/startup-misc.sh
+-ExecStop=/usr/bin/qvm-shutdown -q --all --wait
++ExecStart=%out%/lib/qubes/startup-misc.sh
++ExecStop=@qubes_client@/bin/qvm-shutdown -q --all --wait
+ # QubesDB daemons stop after 60s timeout in worst case; speed it up, since no
+ # VMs are running now
+-ExecStop=-/usr/bin/killall qubesdb-daemon
++ExecStop=-@killall@/bin/killall qubesdb-daemon
+ 
+ [Install]
+ WantedBy=multi-user.target
+diff --git a/linux/systemd/qubes-qmemman.service b/linux/systemd/qubes-qmemman.service
+index a2830ef0..48a1b39b 100644
+--- a/linux/systemd/qubes-qmemman.service
++++ b/linux/systemd/qubes-qmemman.service
+@@ -3,7 +3,7 @@ Description=Qubes memory management daemon
+ 
+ [Service]
+ Type=notify
+-ExecStart=/usr/bin/qmemmand
++ExecStart=%out%/bin/qmemmand
+ StandardOutput=syslog
+ 
+ [Install]
+diff --git a/linux/systemd/qubes-reload-firewall@.service b/linux/systemd/qubes-reload-firewall@.service
+index ac5cb5d8..61680c7f 100644
+--- a/linux/systemd/qubes-reload-firewall@.service
++++ b/linux/systemd/qubes-reload-firewall@.service
+@@ -3,8 +3,8 @@ Description=Reload firewall for VM %i
+ 
+ [Service]
+ Type=simple
+-ExecStart=/usr/bin/qvm-firewall --force-root -r %i
+-ExecStartPost=/bin/sh -c '/usr/bin/qvm-firewall --force-root %i | grep -q "expires at" || systemctl stop %p@%i.timer'
++ExecStart=@qubes_client@/bin/qvm-firewall --force-root -r %i
++ExecStartPost=/bin/sh -c '@qubes_client@/bin/qvm-firewall --force-root %i | grep -q "expires at" || systemctl stop %p@%i.timer'
+ Group=qubes
+ 
+ [Install]
+diff --git a/linux/systemd/qubes-vm@.service b/linux/systemd/qubes-vm@.service
+index 7ccfb53b..f81175fe 100644
+--- a/linux/systemd/qubes-vm@.service
++++ b/linux/systemd/qubes-vm@.service
+@@ -6,7 +6,7 @@ ConditionKernelCommandLine=!qubes.skip_autostart
+ [Service]
+ Type=oneshot
+ Environment=DISPLAY=:0
+-ExecStart=/usr/bin/qvm-start --skip-if-running %i
++ExecStart=@qubes_client@/bin/qvm-start --skip-if-running %i
+ Group=qubes
+ RemainAfterExit=yes
+ 
+diff --git a/linux/systemd/qubesd.service b/linux/systemd/qubesd.service
+index 44711761..a44e1d49 100644
+--- a/linux/systemd/qubesd.service
++++ b/linux/systemd/qubesd.service
+@@ -4,7 +4,7 @@ Before=systemd-user-sessions.service
+ 
+ [Service]
+ Type=notify
+-ExecStart=/usr/bin/qubesd
++ExecStart=%out%/bin/qubesd
+ StandardOutput=syslog
+ KillMode=process
+ Restart=on-failure
+diff --git a/qubes-rpc/qubes.FeaturesRequest b/qubes-rpc/qubes.FeaturesRequest
+index a3f561c5..22c441ca 100755
+--- a/qubes-rpc/qubes.FeaturesRequest
++++ b/qubes-rpc/qubes.FeaturesRequest
+@@ -1,4 +1,4 @@
+ #!/bin/sh
+ 
+-exec /usr/bin/qubesd-query -c /var/run/qubesd.misc.sock -e --fail \
++exec @qubesdb_client@/bin/qubesd-query -c /var/run/qubesd.misc.sock -e --fail \
+          "$QREXEC_REMOTE_DOMAIN" qubes.FeaturesRequest dom0 "" >/dev/null 2>&1
+diff --git a/qubes-rpc/qubes.GetDate b/qubes-rpc/qubes.GetDate
+index 95d8f03f..94585df5 100755
+--- a/qubes-rpc/qubes.GetDate
++++ b/qubes-rpc/qubes.GetDate
+@@ -43,7 +43,7 @@ def main(argv):
+         env = {**os.environ, "LC_ALL": "C"}
+         # print dom0 time if clockvm is dom0 or is not running
+         date_arg = "-Ins" if arg else "-Iseconds"
+-        os.execve("/usr/bin/date", ("date", "-u", date_arg), env)
++        os.execve("@coreutils@/bin/date", ("date", "-u", date_arg), env)
+     else:
+         # passthrough request to the clockvm
+         p = clockvm.run_service("qubes.GetDate" + arg, stdout=None, stdin=subprocess.DEVNULL)
+diff --git a/qubes-rpc/qubes.NotifyTools b/qubes-rpc/qubes.NotifyTools
+index 71bc422d..0c4a8ba1 100755
+--- a/qubes-rpc/qubes.NotifyTools
++++ b/qubes-rpc/qubes.NotifyTools
+@@ -1,4 +1,4 @@
+ #!/bin/sh
+ 
+-exec /usr/bin/qubesd-query -c /var/run/qubesd.misc.sock -e --fail \
++exec @qubesdb_client@/bin/qubesd-query -c /var/run/qubesd.misc.sock -e --fail \
+          "$QREXEC_REMOTE_DOMAIN" qubes.NotifyTools dom0 "" >/dev/null 2>&1
+diff --git a/qubes-rpc/qubes.NotifyUpdates b/qubes-rpc/qubes.NotifyUpdates
+index f51e4fc2..3270821e 100755
+--- a/qubes-rpc/qubes.NotifyUpdates
++++ b/qubes-rpc/qubes.NotifyUpdates
+@@ -1,4 +1,4 @@
+ #!/bin/sh
+ 
+-exec /usr/bin/qubesd-query -c /var/run/qubesd.misc.sock --fail \
++exec @qubesdb_client@/bin/qubesd-query -c /var/run/qubesd.misc.sock --fail \
+          "$QREXEC_REMOTE_DOMAIN" qubes.NotifyUpdates dom0 "" >/dev/null 2>&1
+diff --git a/qubes/app.py b/qubes/app.py
+index 2a00355b..5fd49bbe 100644
+--- a/qubes/app.py
++++ b/qubes/app.py
+@@ -936,7 +936,7 @@ class Qubes(qubes.PropertyHolder):
+         self.env = jinja2.Environment(
+             loader=jinja2.FileSystemLoader([
+                 '/etc/qubes/templates',
+-                '/usr/share/qubes/templates',
++                '%out%/share/qubes/templates',
+             ]),
+             undefined=jinja2.StrictUndefined,
+             autoescape=True)
+diff --git a/qubes/config.py b/qubes/config.py
+index d44ff035..9556926a 100644
+--- a/qubes/config.py
++++ b/qubes/config.py
+@@ -30,10 +30,10 @@ import os.path
+ 
+ qubes_base_dir = "/var/lib/qubes"
+ system_path = {
+-    'qrexec_daemon_path': '/usr/sbin/qrexec-daemon',
+-    'qrexec_client_path': '/usr/bin/qrexec-client',
+-    'qrexec_rpc_multiplexer': '/usr/lib/qubes/qubes-rpc-multiplexer',
+-    'qubesdb_daemon_path': '/usr/sbin/qubesdb-daemon',
++    'qrexec_daemon_path': '@qrexec_dom0@/libexec/qrexec-daemon',
++    'qrexec_client_path': '@qrexec_dom0@/bin/qrexec-client',
++    'qrexec_rpc_multiplexer': '@qrexec_util@/libexec/qubes-rpc-multiplexer',
++    'qubesdb_daemon_path': '@qubesdb_daemon@/bin/qubesdb-daemon',
+ 
+     # Relative to qubes_base_dir
+     'qubes_appvms_dir': 'appvms',
+diff --git a/qubes/device_protocol.py b/qubes/device_protocol.py
+index 3d8b9aaa..c5e215c4 100644
+--- a/qubes/device_protocol.py
++++ b/qubes/device_protocol.py
+@@ -400,7 +400,7 @@ class DeviceInterface:
+         #       subclass        subclass_name           <-- single tab
+         #               prog-if  prog-if_name   <-- two tabs
+         result = {}
+-        with open(f'/usr/share/hwdata/{bus}.ids',
++        with open(f'@hwdata@/share/hwdata/{bus}.ids',
+                   encoding='utf-8', errors='ignore') as pciids:
+             # for `class_name` and `subclass_name`
+             # pylint: disable=used-before-assignment
+diff --git a/qubes/ext/pci.py b/qubes/ext/pci.py
+index 1535a7f9..5ac33fd9 100644
+--- a/qubes/ext/pci.py
++++ b/qubes/ext/pci.py
+@@ -54,7 +54,7 @@ def load_pci_classes():
+     #       subclass        subclass_name           <-- single tab
+     #               prog-if  prog-if_name   <-- two tabs
+     result = {}
+-    with open('/usr/share/hwdata/pci.ids',
++    with open('@hwdata@/share/hwdata/pci.ids',
+               encoding='utf-8', errors='ignore') as pciids:
+         class_id = None
+         subclass_id = None
+diff --git a/qubes/storage/file.py b/qubes/storage/file.py
+index 74161ac1..94ee2de4 100644
+--- a/qubes/storage/file.py
++++ b/qubes/storage/file.py
+@@ -34,8 +34,8 @@ import qubes.storage
+ import qubes.utils
+ 
+ BLKSIZE = 512
+-CREATE_SCRIPT = '/usr/lib/qubes/create-snapshot'
+-DESTROY_SCRIPT = '/usr/lib/qubes/destroy-snapshot'
++CREATE_SCRIPT = '%out%/lib/qubes/create-snapshot'
++DESTROY_SCRIPT = '%out%/lib/qubes/destroy-snapshot'
+ 
+ # 256 KiB chunk, same as in create-snapshot script. Header created by
+ # struct.pack('<4I', 0x70416e53, 1, 1, 256) mimicking write_header()
+diff --git a/qubes/vm/qubesvm.py b/qubes/vm/qubesvm.py
+index 49b2540d..85cb4b08 100644
+--- a/qubes/vm/qubesvm.py
++++ b/qubes/vm/qubesvm.py
+@@ -1815,6 +1815,9 @@ class QubesVM(qubes.vm.mix.net.NetVMMixin, qubes.vm.BaseVM):
+         if not self.debug:
+             qrexec_args.insert(0, "-q")
+ 
++        # Original qrexec daemon had this argument as optional, now it is mandatory
++        qrexec_args.insert(0, "--policy-program=@qrexec_client@/bin/qrexec-policy-exec")
++
+         qrexec_env = os.environ.copy()
+         if not self.features.check_with_template('qrexec', False):
+             self.log.debug(
+diff --git a/templates/libvirt/xen.xml b/templates/libvirt/xen.xml
+index a9ce7c1d..43d64617 100644
+--- a/templates/libvirt/xen.xml
++++ b/templates/libvirt/xen.xml
+@@ -204,8 +204,8 @@
+                     {% endif %}
+                     {% if vm.features.check_with_template('audio-model', False)
+                     or vm.features.check_with_template('stubdom-qrexec', False) %}
+-                        kernel="/usr/libexec/xen/boot/qemu-stubdom-linux-full-kernel"
+-                        ramdisk="/usr/libexec/xen/boot/qemu-stubdom-linux-full-rootfs"
++                        kernel="@xen@/libexec/xen/boot/qemu-stubdom-linux-full-kernel"
++                        ramdisk="@xen@/libexec/xen/boot/qemu-stubdom-linux-full-rootfs"
+                     {% endif %}
+                     />
+                 <input type="tablet" bus="usb"/>
+-- 
+2.45.2
+
diff --git a/pkgs/development/python-modules/qubes-core-admin/0004-fix-fixup-paths.patch b/pkgs/development/python-modules/qubes-core-admin/0004-fix-fixup-paths.patch
new file mode 100644
index 000000000000..ab5b1536185f
--- /dev/null
+++ b/pkgs/development/python-modules/qubes-core-admin/0004-fix-fixup-paths.patch
@@ -0,0 +1,178 @@
+From 6a7a20222a5511748ff8fbe6cafc477299acb999 Mon Sep 17 00:00:00 2001
+From: Yaroslav Bolyukin <iam@lach.pw>
+Date: Mon, 16 Sep 2024 18:54:14 +0200
+Subject: [PATCH 4/6] fix: fixup paths
+
+---
+ Makefile                        | 19 +++++--------------
+ doc/Makefile                    |  4 ++--
+ linux/aux-tools/Makefile        |  8 ++++----
+ linux/aux-tools/startup-misc.sh |  4 ++--
+ linux/system-config/Makefile    |  6 +++---
+ qvm-tools/qubes-hcl-report      |  2 +-
+ qvm-tools/qvm-console-dispvm    |  2 +-
+ qvm-tools/qvm-sync-clock        |  2 +-
+ relaxng/Makefile                |  2 +-
+ setup.py                        |  2 +-
+ 10 files changed, 21 insertions(+), 30 deletions(-)
+
+diff --git a/Makefile b/Makefile
+index 89cc36fc..05fe8910 100644
+--- a/Makefile
++++ b/Makefile
+@@ -188,7 +188,6 @@ ifeq ($(BACKEND_VMM),xen)
+ endif
+ 	mkdir -p $(DESTDIR)/etc/qubes-rpc
+ 	mkdir -p $(DESTDIR)/etc/qubes/policy.d
+-	mkdir -p $(DESTDIR)/usr/libexec/qubes
+ 	install -m 0644 qubes-rpc-policy/90-default.policy \
+ 		$(DESTDIR)/etc/qubes/policy.d/90-default.policy
+ 	install -m 0644 qubes-rpc-policy/85-admin-backup-restore.policy \
+@@ -199,12 +198,12 @@ endif
+ 	cp qubes-rpc/qubes.NotifyTools $(DESTDIR)/etc/qubes-rpc/
+ 	cp qubes-rpc/qubes.NotifyUpdates $(DESTDIR)/etc/qubes-rpc/
+ 	cp qubes-rpc/qubes.ConnectTCP $(DESTDIR)/etc/qubes-rpc/
+-	install -m 0755 qvm-tools/qubes-bug-report $(DESTDIR)/usr/bin/qubes-bug-report
+-	install -m 0755 qvm-tools/qubes-hcl-report $(DESTDIR)/usr/bin/qubes-hcl-report
+-	install -m 0755 qvm-tools/qvm-sync-clock $(DESTDIR)/usr/bin/qvm-sync-clock
+-	install -m 0755 qvm-tools/qvm-console-dispvm $(DESTDIR)/usr/bin/qvm-console-dispvm
++	install -m 0755 qvm-tools/qubes-bug-report $(DESTDIR)/bin/qubes-bug-report
++	install -m 0755 qvm-tools/qubes-hcl-report $(DESTDIR)/bin/qubes-hcl-report
++	install -m 0755 qvm-tools/qvm-sync-clock $(DESTDIR)/bin/qvm-sync-clock
++	install -m 0755 qvm-tools/qvm-console-dispvm $(DESTDIR)/bin/qvm-console-dispvm
+ 	for method in $(ADMIN_API_METHODS_SIMPLE); do \
+-		ln -sf ../../var/run/qubesd.sock \
++		ln -sf /var/run/qubesd.sock \
+ 			$(DESTDIR)/etc/qubes-rpc/$$method || exit 1; \
+ 	done
+ 	install qubes-rpc/admin.vm.volume.Import $(DESTDIR)/etc/qubes-rpc/
+@@ -238,14 +237,6 @@ endif
+ 	mkdir -p "$(DESTDIR)$(DOCDIR)"
+ 	cp qubes/storage/callback.json.example "$(DESTDIR)$(DOCDIR)/qubes_callback.json.example"
+ 
+-	mkdir -p $(DESTDIR)$(DATADIR)
+-	mkdir -p $(DESTDIR)$(DATADIR)/vm-templates
+-	mkdir -p $(DESTDIR)$(DATADIR)/appvms
+-	mkdir -p $(DESTDIR)$(DATADIR)/vm-kernels
+-	mkdir -p $(DESTDIR)$(DATADIR)/backup
+-	mkdir -p $(DESTDIR)$(STATEDIR)
+-	mkdir -p $(DESTDIR)$(LOGDIR)
+-
+ msi:
+ 	rm -rf destinstdir
+ 	mkdir -p destinstdir
+diff --git a/doc/Makefile b/doc/Makefile
+index 2f3e8abe..302803d1 100644
+--- a/doc/Makefile
++++ b/doc/Makefile
+@@ -165,6 +165,6 @@ autoxml.rst: ../relaxng/qubes.rng example.xml
+ 
+ .PHONY: install
+ install: man
+-	mkdir -p $(DESTDIR)/usr/share/man/man1
++	mkdir -p $(DESTDIR)/share/man/man1
+ 	rm -rf $(BUILDDIR)/man/_static
+-	cp $(BUILDDIR)/man/* $(DESTDIR)/usr/share/man/man1/
++	cp $(BUILDDIR)/man/* $(DESTDIR)/share/man/man1/
+diff --git a/linux/aux-tools/Makefile b/linux/aux-tools/Makefile
+index d919c84f..6bfbe916 100644
+--- a/linux/aux-tools/Makefile
++++ b/linux/aux-tools/Makefile
+@@ -2,7 +2,7 @@ all:
+ 	true
+ 
+ install:
+-	mkdir -p $(DESTDIR)/usr/lib/qubes
+-	cp cleanup-dispvms $(DESTDIR)/usr/lib/qubes
+-	cp startup-misc.sh $(DESTDIR)/usr/lib/qubes
+-	cp fix-dir-perms.sh $(DESTDIR)/usr/lib/qubes/
++	mkdir -p $(DESTDIR)/lib/qubes
++	cp cleanup-dispvms $(DESTDIR)/lib/qubes
++	cp startup-misc.sh $(DESTDIR)/lib/qubes
++	cp fix-dir-perms.sh $(DESTDIR)/lib/qubes/
+diff --git a/linux/aux-tools/startup-misc.sh b/linux/aux-tools/startup-misc.sh
+index 6a282fe5..d66b609f 100755
+--- a/linux/aux-tools/startup-misc.sh
++++ b/linux/aux-tools/startup-misc.sh
+@@ -1,9 +1,9 @@
+-#!/bin/sh
++#!/usr/bin/env bash
+ 
+ # Misc dom0 startup setup
+ 
+ %out%/lib/qubes/fix-dir-perms.sh
+-DOM0_MAXMEM=$(/usr/sbin/xl list 0 | tail -1 | awk '{ print $3 }')
++DOM0_MAXMEM=$(xl list 0 | tail -1 | awk '{ print $3 }')
+ xenstore-write /local/domain/0/memory/static-max $[ $DOM0_MAXMEM * 1024 ]
+ 
+ xl sched-credit -d 0 -w 2000
+diff --git a/linux/system-config/Makefile b/linux/system-config/Makefile
+index 68ce7f50..74928d2f 100644
+--- a/linux/system-config/Makefile
++++ b/linux/system-config/Makefile
+@@ -2,6 +2,6 @@ all:
+ 	true
+ 
+ install:
+-	mkdir -p $(DESTDIR)/etc/xen/scripts $(DESTDIR)/usr/lib/qubes
+-	install -m 0755 create-snapshot destroy-snapshot $(DESTDIR)/usr/lib/qubes
+-	install -m 0644 -D tmpfiles-qubes.conf $(DESTDIR)/usr/lib/tmpfiles.d/qubes.conf
++	mkdir -p $(DESTDIR)/etc/xen/scripts $(DESTDIR)/lib/qubes
++	install -m 0755 create-snapshot destroy-snapshot $(DESTDIR)/lib/qubes
++	install -m 0644 -D tmpfiles-qubes.conf $(DESTDIR)/lib/tmpfiles.d/qubes.conf
+diff --git a/qvm-tools/qubes-hcl-report b/qvm-tools/qubes-hcl-report
+index 831b04d6..6e8ad6cc 100755
+--- a/qvm-tools/qubes-hcl-report
++++ b/qvm-tools/qubes-hcl-report
+@@ -1,4 +1,4 @@
+-#!/bin/bash --
++#!/usr/bin/env bash --
+ 
+ # The Qubes OS Project, https://www.qubes-os.org
+ #
+diff --git a/qvm-tools/qvm-console-dispvm b/qvm-tools/qvm-console-dispvm
+index 73a0f79d..5dc44267 100755
+--- a/qvm-tools/qvm-console-dispvm
++++ b/qvm-tools/qvm-console-dispvm
+@@ -1,4 +1,4 @@
+-#!/bin/bash --
++#!/usr/bin/env bash --
+ set -eu
+ print_usage() {
+ cat >&2 << USAGE
+diff --git a/qvm-tools/qvm-sync-clock b/qvm-tools/qvm-sync-clock
+index 930cef85..0771eb1b 100755
+--- a/qvm-tools/qvm-sync-clock
++++ b/qvm-tools/qvm-sync-clock
+@@ -1,4 +1,4 @@
+-#!/usr/bin/python3
++#!/usr/bin/env python3
+ # -*- encoding: utf8 -*-
+ #
+ # The Qubes OS Project, http://www.qubes-os.org
+diff --git a/relaxng/Makefile b/relaxng/Makefile
+index 922179a3..18308b71 100644
+--- a/relaxng/Makefile
++++ b/relaxng/Makefile
+@@ -1,4 +1,4 @@
+-RELAXNGPATH = /usr/share/doc/qubes/relaxng
++RELAXNGPATH ?= /usr/share/doc/qubes/relaxng
+ install:
+ 	mkdir -p $(DESTDIR)$(RELAXNGPATH)
+ 	cp *.rng $(DESTDIR)$(RELAXNGPATH)
+diff --git a/setup.py b/setup.py
+index 69bace60..442706ef 100644
+--- a/setup.py
++++ b/setup.py
+@@ -19,7 +19,7 @@ def get_console_scripts():
+ # create simple scripts that run much faster than "console entry points"
+ class CustomInstall(setuptools.command.install.install):
+     def run(self):
+-        bin = os.path.join(self.root, "usr/bin")
++        bin = os.path.join(self.root, "bin")
+         try:
+             os.makedirs(bin)
+         except:
+-- 
+2.45.2
+
diff --git a/pkgs/development/python-modules/qubes-core-admin/0005-fix-data_percent-might-be-empty.patch b/pkgs/development/python-modules/qubes-core-admin/0005-fix-data_percent-might-be-empty.patch
new file mode 100644
index 000000000000..3cb1f1a8ee9e
--- /dev/null
+++ b/pkgs/development/python-modules/qubes-core-admin/0005-fix-data_percent-might-be-empty.patch
@@ -0,0 +1,56 @@
+From 3d56e8b0f177f98914cecbe0d45afefa22c952ec Mon Sep 17 00:00:00 2001
+From: Yaroslav Bolyukin <iam@lach.pw>
+Date: Mon, 16 Sep 2024 18:54:21 +0200
+Subject: [PATCH 5/6] fix: data_percent might be empty
+
+Qubes skips any volume, for which data_percent is reported as empty
+string. This is, however, the correct behavior for inactive volume
+group, and qubes already checks if volume is active.
+
+Allowing Qubes to see this volume makes it possible to provide better
+errors to the user, instead of "volume XXX does not exists", user will
+now see "volume XXX is not active", which makes it clear what does he
+need to change in his configuration.
+---
+ qubes/storage/lvm.py | 13 +++++++++++--
+ 1 file changed, 11 insertions(+), 2 deletions(-)
+
+diff --git a/qubes/storage/lvm.py b/qubes/storage/lvm.py
+index ccb1aba6..459621b0 100644
+--- a/qubes/storage/lvm.py
++++ b/qubes/storage/lvm.py
+@@ -211,7 +211,7 @@ _init_cache_cmd = [_lvm, 'lvs', '--noheadings', '-o',
+ if os.getuid() != 0:
+     _init_cache_cmd.insert(0, _sudo)
+ 
+-def _parse_lvm_cache(lvm_output):
++def _parse_lvm_cache(lvm_output, log=logging.getLogger('qubes.storage.lvm')):
+     # Assume that LVM produces correct JSON.
+     out_list = json.loads(lvm_output)["report"][0]["lv"]
+     result = {}
+@@ -220,12 +220,21 @@ def _parse_lvm_cache(lvm_output):
+             pool_name, name = row['vg_name'], row['lv_name']
+             size, usage_percent = row['lv_size'], row['data_percent']
+         except KeyError:
++            log.warning("key error in row %s", row)
+             continue
+-        if '' in [pool_name, name, size, usage_percent]:
++        if '' in [pool_name, name, size]: #, usage_percent]:
++            log.warning("empty field error in row %s", row)
+             continue
+         pool_lv, attr, origin = row['pool_lv'], row['lv_attr'], row['origin']
+         metadata_size = row['lv_metadata_size']
+         metadata_percent = row['metadata_percent']
++
++        # LVM returns empty strings in some cases, this needs to be dealt with.
++        if usage_percent == '':
++            usage_percent = '0'
++        if metadata_percent == '':
++            metadata_percent = '0'
++
+         name = pool_name + "/" + name
+         size = int(size[:-1])  # Remove 'B' suffix
+         usage = int(size / 100 * float(usage_percent))
+-- 
+2.45.2
+
diff --git a/pkgs/development/python-modules/qubes-core-admin/0006-fix-python-prefix-arg.patch b/pkgs/development/python-modules/qubes-core-admin/0006-fix-python-prefix-arg.patch
new file mode 100644
index 000000000000..8b313e2c2c71
--- /dev/null
+++ b/pkgs/development/python-modules/qubes-core-admin/0006-fix-python-prefix-arg.patch
@@ -0,0 +1,25 @@
+From 94e7c943206537658d7a16f4035d4557067fbf68 Mon Sep 17 00:00:00 2001
+From: Yaroslav Bolyukin <iam@lach.pw>
+Date: Mon, 16 Sep 2024 20:41:53 +0200
+Subject: [PATCH 6/6] fix: python prefix arg
+
+---
+ Makefile | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/Makefile b/Makefile
+index 05fe8910..f2b65d20 100644
+--- a/Makefile
++++ b/Makefile
+@@ -178,7 +178,7 @@ ifeq ($(OS),Linux)
+ 	$(MAKE) install -C linux/aux-tools
+ 	$(MAKE) install -C linux/system-config
+ endif
+-	$(PYTHON) setup.py install -O1 --skip-build --root $(DESTDIR)
++	$(PYTHON) setup.py install -O1 --skip-build $(PYTHON_PREFIX_ARG) --root $(DESTDIR)
+ 	# skipping qvm-device symlink installation, qvm-device is a binary in qubes-core-admin-client, not in qubes-core-admin!
+ 	$(MAKE) install -C relaxng
+ 	mkdir -p $(DESTDIR)/etc/qubes
+-- 
+2.45.2
+
diff --git a/pkgs/development/python-modules/qubes-core-admin/default.nix b/pkgs/development/python-modules/qubes-core-admin/default.nix
new file mode 100644
index 000000000000..16855ec6faf1
--- /dev/null
+++ b/pkgs/development/python-modules/qubes-core-admin/default.nix
@@ -0,0 +1,171 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lxml,
+  docutils,
+  jinja2,
+  pyaml,
+  qubes-core-qrexec,
+  qubes-core-qubesdb,
+  qubes-core-admin-client,
+  qubes-core-libvirt,
+  pyinotify,
+  toPythonModule,
+  killall,
+  writeScript,
+  coreutils,
+  gawk,
+  pkgs,
+  patsh,
+  bash,
+  lvm2,
+  util-linux,
+  substituteAll,
+  writeShellScript,
+  distutils,
+  setuptools,
+  fetchpatch,
+
+  qubes-vmm-xen,
+  qubes-vmm-pyxen,
+  qubes-core-qubesdb-client ? pkgs.qubes-core-qubesdb,
+  qubes-core-qubesdb-daemon ? pkgs.qubes-core-qubesdb.daemon,
+
+  # Uses entrypoints to provide usb device type extension.
+  # It may make sense to pass it to systemd service PYTHONPATH?
+  qubes-app-linux-usb-proxy,
+}:
+
+let
+  inherit (pkgs) hwdata findutils;
+
+  # Original qubes.GetDate RPC uses qubes-core-admin-client package api, and
+  # we want to avoid circular dependency here.
+  # This script is short, and easily reproducible in just bash.
+  # The only bad thing here is that original supports ClockVM... But they are
+  # not used in dom0 anyway.
+  getDateRpc = writeShellScript "qubes.GetDate" ''
+    if test "$#" -lt 1 || test "$#" -gt 2; then
+      echo "wrong number of arguments, must have at most 1" >&2
+      exit 1
+    fi
+
+    arg="-Iseconds"
+    if test "$#" -ge 2 && test "$1" -ne 0; then
+      arg="-Ins"
+    fi
+
+    env -i date -u $arg
+  '';
+
+  version = "4.3.6";
+  src = fetchFromGitHub {
+    owner = "QubesOS";
+    repo = "qubes-core-admin";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-wOkY0qeUF1VezSGTMzYfoELyed058rmjIDEQonSqKeg=";
+  };
+in
+buildPythonPackage {
+  inherit version src;
+  pname = "qubes-core-admin";
+  format = "custom";
+
+  patches = [
+    ./0001-refactor-use-mutable-systemd.patch
+    ./0002-fix-broken-qvm-device-symlinks.patch
+    (substituteAll {
+      # Note that out is substituted using %out%, and the actual
+      # substitution is done in postPatch
+      src = ./0003-refactor-template-paths.patch;
+      env = {
+        inherit killall hwdata coreutils;
+        qubes_client = qubes-core-admin-client;
+        qrexec_dom0 = qubes-core-qrexec.dom0;
+        qrexec_util = qubes-core-qrexec.util;
+        qrexec_client = qubes-core-qrexec;
+        qubesdb_daemon = qubes-core-qubesdb-daemon;
+        qubesdb_client = qubes-core-qubesdb-client;
+        qubes_vmm_xen = qubes-vmm-xen;
+      };
+    })
+    ./0004-fix-fixup-paths.patch
+    ./0005-fix-data_percent-might-be-empty.patch
+    ./0006-fix-python-prefix-arg.patch
+
+    # Accepted upstream, remove after package update
+    # https://github.com/QubesOS/qubes-core-admin/pull/619
+    (fetchpatch {
+      name = "bad-field-name";
+      url = "https://patch-diff.githubusercontent.com/raw/QubesOS/qubes-core-admin/pull/619.patch";
+      hash = "sha256-CiDxk8CdDU6Kv6Wp5QTsgifWLeernvOg4bm6nJt/gjE=";
+    })
+  ];
+
+  postPatch = ''
+    cat linux/aux-tools/startup-misc.sh
+    substituteInPlace \
+      linux/{aux-tools/startup-misc.sh,systemd/qubes-{core,qmemman}.service,systemd/qubesd.service} \
+      qubes/{app.py,storage/file.py} \
+      --replace-fail "%out%" "$out"
+
+    substituteInPlace qubes-rpc-policy/generate-admin-policy \
+      --replace-fail "#!/usr/bin/python3" "#!/usr/bin/env python3"
+    # FIXME: Shouldn't it use build-system/nativeBuildInputs/idk?
+    wrapPythonProgramsIn qubes-rpc-policy "${lxml} ${docutils} ${jinja2} ${pyaml}"
+  '';
+
+  nativeBuildInputs = [
+    patsh
+    setuptools
+    distutils
+  ];
+
+  propagatedBuildInputs = [
+    lxml
+    docutils
+    jinja2
+    pyaml
+    qubes-core-qrexec
+    qubes-core-qubesdb
+    qubes-core-admin-client
+    qubes-core-libvirt
+    qubes-app-linux-usb-proxy
+    pyinotify
+    qubes-vmm-pyxen
+
+    # For scripts
+    bash
+    lvm2
+    util-linux.bin
+    coreutils
+  ];
+
+  buildFlags = ["all"];
+
+  dontUsePypaInstall = true;
+  postInstall = ''
+    mkdir -p $man/share
+
+    # TODO: Move to libexec?
+    patsh -f $out/lib/qubes/create-snapshot -s ${builtins.storeDir}
+    patsh -f $out/lib/qubes/destroy-snapshot -s ${builtins.storeDir}
+    wrapPythonProgramsIn $out/lib/qubes ${qubes-core-admin-client}
+
+    cp ${getDateRpc} $out/etc/qubes-rpc/qubes.GetDate
+  '';
+
+  makeFlags = [
+    "DESTDIR=$(out)"
+    "DOCDIR=/share/doc/qubes"
+    "RELAXNGPATH=/share/doc/qubes/relaxng"
+    "FILESDIR=/share/qubes"
+    "UNITDIR=/lib/systemd/system"
+    "BACKEND_VMM=xen"
+    "PYTHON_PREFIX_ARG=--prefix=."
+  ];
+
+  pythonImportsCheck = [ "qubes" ];
+
+  outputs = ["out" "man"];
+}
