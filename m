From: "KenMacD" <KenMacD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wpa_supplicant_gui: could not get status from wpa_supplicant after harden
Date: Tue, 30 Dec 2025 23:24:18 +0000
Message-ID: <475438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475438
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

After updating past #427528 I can no longer use `wpa_gui` to configure wireless interfaces. `wpa_cli` works fine. As a test I added this following patch, but it still does not connect. (It does seem to hang after the patches rather than start quickly).

```patch
diff '--color=auto' -ru wpa_supplicant-2.11.orig/wpa_supplicant/wpa_gui-qt4/wpagui.cpp wpa_supplicant-2.11/wpa_supplicant/wpa_gui-qt4/wpagui.cpp
--- a/wpa_supplicant/wpa_gui-qt4/wpagui.cpp	2025-12-30 15:07:02.049088083 -0400
+++ b/wpa_supplicant/wpa_gui-qt4/wpagui.cpp	2025-12-30 15:24:31.769920271 -0400
@@ -137,7 +137,7 @@
 	ctrl_conn = NULL;
 	monitor_conn = NULL;
 	msgNotifier = NULL;
-	ctrl_iface_dir = strdup("/var/run/wpa_supplicant");
+	ctrl_iface_dir = strdup("/run/wpa_supplicant/control");
 	signalMeterInterval = 0;
 
 	parse_argv();
@@ -385,12 +385,12 @@
 	}
 
 	debug("Trying to connect to '%s'", cfile);
-	ctrl_conn = wpa_ctrl_open(cfile);
+	ctrl_conn = wpa_ctrl_open2(cfile, "/run/wpa_supplicant/client");
 	if (ctrl_conn == NULL) {
 		free(cfile);
 		return -1;
 	}
-	monitor_conn = wpa_ctrl_open(cfile);
+	monitor_conn = wpa_ctrl_open2(cfile, "/run/wpa_supplicant/client");
 	free(cfile);
 	if (monitor_conn == NULL) {
 		wpa_ctrl_close(ctrl_conn);
```

### Steps to reproduce

Update to the latest version and attempt to use `wpa_gui` to configure wireless networks.

### Expected behaviour

The gui tool was connecting/working prior to updating

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251228.c0b0e0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - nixpkgs: `/nix/store/xzl5dhddgjxp2p18h5qpkhvlkp8128j1-source`

### Notify maintainers

@rnhmjoj

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/475438
