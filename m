From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openbao: declarative plugin does not work well with NixOS
Date: Thu, 30 Apr 2026 10:11:44 +0000
Message-ID: <513847.c4351573057@nixpkgs.nixlore.dev>
In-Reply-To: <513847@nixpkgs.nixlore.dev>
References: <513847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513847#issuecomment-4351573057
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes I thought so, and I think all of *Directory variants are all mounted noexec. So adding `/var/lib/openbao` and `/var/lib/private/openbao` to `ExecPath` do not work.
> _sigh_ I believe putting the directory into impermanence persistence directory could work, but how do I set up that directory's ownership and permission, so it's private to bao and can be used via `ReadWritePath=` and `ExecPath=`?

It's `ExecPaths=` not `ExecPath=`.

```diff
diff --git a/nixos/tests/openbao.nix b/nixos/tests/openbao.nix
index 94e1f0af7ec4..7ad0dc9c3523 100644
--- a/nixos/tests/openbao.nix
+++ b/nixos/tests/openbao.nix
@@ -39,9 +39,25 @@ in
           api_addr = "https://${domain}:8200";
 
           storage.raft.path = "/var/lib/openbao";
+
+          plugin = [
+            {
+              secret.aws = {
+                image = "ghcr.io/openbao/openbao-plugin-secrets-aws";
+                version = "v0.3.0-beta20260326";
+                sha256sum = "9aaa8f2597f1bfa98a727a6230d9c7f62f096e1d25607fab3a9f9cc8ce48af7a";
+                binary_name = "openbao-plugin-secrets-aws";
+              };
+            }
+          ];
+          plugin_directory = "/var/lib/private/openbao/plugins";
+          plugin_auto_download = true;
+          plugin_auto_register = true;
         };
       };
 
+      systemd.services.openbao.serviceConfig.ExecPaths = [ "/var/lib/openbao" ];
+
       environment.variables = {
         BAO_ADDR = config.services.openbao.settings.api_addr;
         BAO_FORMAT = "json";

```

You can then use the following commands to test. Because we download the plugin from https://ghcr.io, we need to run the test outside the build sandbox, since the build sandbox has no internet.

```shellSession
$ nix-build -A nixosTests.openbao.driver
/nix/store/xs5wdh4xz44s5i0f98gf04vkl2s1dyg6-nixos-test-driver-openbao

$ result/bin/nixos-test-driver
[...]
machine # [   14.854619] bao[1125]: 2026-04-30T10:03:37.652Z [INFO]  core: successfully setup plugin catalog: plugin-directory=/var/lib/private/openbao/plugins
machine # [   14.855656] bao[1125]: 2026-04-30T10:03:37.652Z [INFO]  core.oci-plugins: starting OCI plugin downloading
machine # [   14.856629] bao[1125]: 2026-04-30T10:03:37.653Z [INFO]  core.oci-plugins: downloading plugin from OCI registry: plugin=secret-aws url=ghcr.io/openbao/openbao-plugin-secrets-aws:v0.3.0-beta20260326
machine # [   16.105911] bao[1125]: 2026-04-30T10:03:38.905Z [INFO]  core.oci-plugins: found plugin binary in OCI image: plugin=secret-aws entry=openbao-plugin-secrets-aws size=24834232
machine # [   16.401822] bao[1125]: 2026-04-30T10:03:39.201Z [INFO]  core.oci-plugins: successfully downloaded and validated plugin: plugin=secret-aws cached_path=/var/lib/private/openbao/plugins/.oci-cache/secret-aws/9aaa8f25/openbao-plugin-secrets-aws symlink_path=/var/lib/private/openbao/plugins/secret-aws-v0.3.0-beta20260326 hash=9aaa8f2597f1bfa98a727a6230d9c7f62f096e1d25607fab3a9f9cc8ce48af7a
machine # [   16.403979] bao[1125]: 2026-04-30T10:03:39.203Z [INFO]  core.oci-plugins: OCI plugin downloading completed
machine # [   16.404565] bao[1125]: 2026-04-30T10:03:39.203Z [INFO]  core.oci-plugins: starting OCI plugin registration
machine # [   16.405446] bao[1125]: 2026-04-30T10:03:39.204Z [INFO]  core: registering new declarative plugin: name=aws type=secret version=v0.3.0-beta20260326 sha256=9aaa8f2597f1bfa98a727a6230d9c7f62f096e1d25607fab3a9f9cc8ce48af7a
machine # [   16.480909] bao[1125]: 2026-04-30T10:03:39.280Z [INFO]  core.oci-plugins: OCI plugin registration completed
[...]
test script finished in 20.83s
cleanup
kill QemuMachine (pid 22497)
machine # qemu-system-x86_64: terminating on signal 15 from pid 22490 (/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13)
(finished: cleanup, in 0.07 seconds)
```
