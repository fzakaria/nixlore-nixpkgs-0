From: "Floris-Andrei Stoica-Marcu" <floris.stoica@frisbo.ro>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-container: add new options to docs
Date: Sun, 11 Jan 2026 00:50:12 +0000
Message-ID: <478888.patch.70496c9457fc@nixpkgs.nixlore.dev>
In-Reply-To: <478888@nixpkgs.nixlore.dev>
References: <478888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478888/commits/70496c9457fcc75ae16a5572e4f48c9c3f67d0e2
X-GitHub-Login: SMFloris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../imperative-containers.section.md          | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/nixos/doc/manual/administration/imperative-containers.section.md b/nixos/doc/manual/administration/imperative-containers.section.md
index 3ea78c63ea08..c71135a6e475 100644
--- a/nixos/doc/manual/administration/imperative-containers.section.md
+++ b/nixos/doc/manual/administration/imperative-containers.section.md
@@ -34,6 +34,30 @@ chosen as container IP. This behavior can be altered by setting
     --local-address 10.235.1.2 --host-address 10.235.1.1
 ```
 
+You can bind mount directories from the host into the container, either read-write or read-only:
+
+```ShellSession
+# nixos-container create foo --bind /host/directory:/container/directory --bind-ro /host/ro-dir:/container/ro-dir
+```
+
+You can restrict system calls using seccomp filters:
+
+```ShellSession
+# nixos-container create foo --system-call-filter="@clock"
+```
+
+Add or drop Linux capabilities for security hardening:
+
+```ShellSession
+# nixos-container create foo --capability="CAP_NET_RAW" --drop-capability="CAP_SYS_ADMIN"
+```
+
+Pass additional flags to systemd-nspawn using `--extra-flags`:
+
+```ShellSession
+# nixos-container create foo --extra-flags="--private-network"
+```
+
 Creating a container does not start it. To start the container, run:
 
 ```ShellSession
