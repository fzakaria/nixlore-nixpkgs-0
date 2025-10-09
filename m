From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] nixos/infinoted: move dir creation out of start script
Date: Thu, 09 Oct 2025 10:01:52 +0000
Message-ID: <450232.patch.f6ac44c9a37c@nixpkgs.nixlore.dev>
In-Reply-To: <450232@nixpkgs.nixlore.dev>
References: <450232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450232/commits/f6ac44c9a37c05f580045e3870dea8b4158ed9b0
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/editors/infinoted.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/editors/infinoted.nix b/nixos/modules/services/editors/infinoted.nix
index fe58552369d7..3c6f91665bf6 100644
--- a/nixos/modules/services/editors/infinoted.nix
+++ b/nixos/modules/services/editors/infinoted.nix
@@ -140,9 +140,9 @@ in
         User = cfg.user;
         Group = cfg.group;
         PermissionsStartOnly = true;
+        StateDirectory = [ "infinoted" ];
       };
       preStart = ''
-        mkdir -p /var/lib/infinoted
         install -o ${cfg.user} -g ${cfg.group} -m 0600 /dev/null /var/lib/infinoted/infinoted.conf
         cat >>/var/lib/infinoted/infinoted.conf <<EOF
         [infinoted]
