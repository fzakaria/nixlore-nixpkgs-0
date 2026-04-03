From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/30] nixos/testing/hardcoded-secret: describe how secrets are written
Date: Fri, 03 Apr 2026 16:53:37 +0000
Message-ID: <506343.patch.ad2ecb1796b5@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/ad2ecb1796b566b9b0cad3c74ca1a83fe5eeccb2
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The description of `fileSecrets` did not tell when and how the provider
writes each secret. Add this to the description, so that the option
documentation has the behavior of the provider.

Assisted-by: Claude:claude-opus-5-5
---
 nixos/modules/testing/hardcoded-secret.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/testing/hardcoded-secret.nix b/nixos/modules/testing/hardcoded-secret.nix
index 184e16719fdd..993475f34974 100644
--- a/nixos/modules/testing/hardcoded-secret.nix
+++ b/nixos/modules/testing/hardcoded-secret.nix
@@ -37,6 +37,12 @@ in
         while this module set runtime permissions on the file.
         This makes the tests more accurate, ensuring the permissions
         set by the contract consumer are correct.
+
+        For each entry, a service writes `providerOptions.content` to `response.path`,
+        with the `mode`, `owner` and `group` from `request`.
+        The service runs after `systemd-sysusers` or `userborn`, and before `sysinit.target`,
+        thus the file exists before the services that use it start.
+        The content is also in the Nix store, where each user can read it.
       '';
       example = lib.literalExpression ''
         {
