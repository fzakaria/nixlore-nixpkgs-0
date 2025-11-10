From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] test/fish: update fish_complete_path test for standalone mode
Date: Mon, 10 Nov 2025 12:19:04 +0000
Message-ID: <460330.patch.a92b1a2d2126@nixpkgs.nixlore.dev>
In-Reply-To: <460330@nixpkgs.nixlore.dev>
References: <460330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460330/commits/a92b1a2d2126b8a74df19107b5be8dd4def1e860
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/fish.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/fish.nix b/nixos/tests/fish.nix
index 84ffd71f7ddc..84de7f061752 100644
--- a/nixos/tests/fish.nix
+++ b/nixos/tests/fish.nix
@@ -22,7 +22,7 @@
       machine.wait_for_file("/etc/fish/generated_completions/coreutils.fish")
       machine.wait_for_file("/etc/fish/generated_completions/kill.fish")
       machine.succeed(
-          "fish -ic 'echo $fish_complete_path' | grep -q '/share/fish/completions /etc/fish/generated_completions /root/.cache/fish/generated_completions$'"
+          "fish -ic 'echo $fish_complete_path' | grep -q '/share/fish/vendor_completions.d /etc/fish/generated_completions /root/.cache/fish/generated_completions$'"
       )
     '';
 }
