From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/30] ollama: avoid prefetching src twice in updateScript
Date: Sun, 22 Nov 2026 23:05:43 +0000
Message-ID: <591897.patch.a57d11d9c97a@nixpkgs.nixlore.dev>
In-Reply-To: <591897@nixpkgs.nixlore.dev>
References: <591897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591897/commits/a57d11d9c97a2620811b76d41cd462e39b9e8bc6
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ol/ollama/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ol/ollama/update.sh b/pkgs/by-name/ol/ollama/update.sh
index 1e8dc5b87c0d..4a46042b1ced 100755
--- a/pkgs/by-name/ol/ollama/update.sh
+++ b/pkgs/by-name/ol/ollama/update.sh
@@ -18,4 +18,4 @@ update-source-version ollama "$llama_cpp_version" \
   --source-key=llamaCppSrc \
   --version-key=llamaCppVersion
 
-nix-update ollama --version=skip
+nix-update ollama --version=skip --no-src
