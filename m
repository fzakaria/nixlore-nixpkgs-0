From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: add section about overriding systemd units
Date: Fri, 28 Aug 2026 13:49:51 +0000
Message-ID: <557388.patch.317119d1de3a@nixpkgs.nixlore.dev>
In-Reply-To: <557388@nixpkgs.nixlore.dev>
References: <557388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557388/commits/317119d1de3a55096b203fb29d5465a7e25f89a2
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../administration/service-mgmt.chapter.md    | 42 +++++++++++++++++++
 nixos/doc/manual/redirects.json               |  3 ++
 2 files changed, 45 insertions(+)

diff --git a/nixos/doc/manual/administration/service-mgmt.chapter.md b/nixos/doc/manual/administration/service-mgmt.chapter.md
index ace246d54d92..9c78a95a133e 100644
--- a/nixos/doc/manual/administration/service-mgmt.chapter.md
+++ b/nixos/doc/manual/administration/service-mgmt.chapter.md
@@ -171,3 +171,45 @@ example illustrates this:
   };
 }
 ```
+
+### Overriding a package-provided unit {#sect-nixos-systemd-overriding-vendored-units}
+
+When a unit of the same name is provided both by a package in
+[](#opt-systemd.packages) and by `systemd.services`/`systemd.sockets`/etc.,
+NixOS does not replace the package's unit file by default.
+With the default `overrideStrategy` of `asDropinIfExists`, it instead places
+its own unit fragment in `<unit-name>.d/overrides.conf`, a systemd
+[drop-in file](https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html#id-1.14.3).
+systemd loads the vendored unit file first, then merges each drop-in on top
+of it.
+
+Drop-ins only *replace* single-value directives, such as `Description=`.
+For directives that may be listed multiple times, such as `ExecStart=`,
+`Environment=`, `After=`, or `CapabilityBoundingSet=`, each assignment
+*adds* to the ones already collected from the vendored unit and from
+earlier drop-ins, rather than replacing them.
+So setting e.g. `serviceConfig.ExecStart` in a NixOS module does not
+replace the package's `ExecStart=`, but rather adds a second one to the
+list.
+
+To fully replace such a directive instead of extending it, assign an
+empty string as the first list element.
+This resets the directive, discarding every value collected so far,
+before the following elements are collected into it again:
+
+```nix
+{
+  systemd.packages = [ pkgs.someDaemon ];
+
+  systemd.services.someDaemon.serviceConfig = {
+    # Discard the package's ExecStart= and replace it with our own.
+    ExecStart = [
+      ""
+      "${lib.getExe pkgs.someDaemon} --config /etc/someDaemon.conf"
+    ];
+
+    # Discard the package's EnvironmentFile= entirely.
+    EnvironmentFile = [ "" ];
+  };
+}
+```
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 9901e543a346..ec9e757fc207 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -271,6 +271,9 @@
   "sec-test-vm-ssh-access": [
     "index.html#sec-test-vm-ssh-access"
   ],
+  "sect-nixos-systemd-overriding-vendored-units": [
+    "index.html#sect-nixos-systemd-overriding-vendored-units"
+  ],
   "ssec-all-machine-objects": [
     "index.html#ssec-all-machine-objects"
   ],
