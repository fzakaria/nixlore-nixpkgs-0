From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wyoming/faster-whisper: fix sherpa stt library dependency match
Date: Sun, 01 Mar 2026 22:04:21 +0000
Message-ID: <495627.patch.ed83312fbc8d@nixpkgs.nixlore.dev>
In-Reply-To: <495627@nixpkgs.nixlore.dev>
References: <495627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495627/commits/ed83312fbc8d945aad6368183ae53b9ec36edb87
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/home-automation/wyoming/faster-whisper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
index 2d67bf8c8e5e..834cd7c6b774 100644
--- a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
+++ b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
@@ -315,7 +315,7 @@ in
                 options.sttLibrary == "onnx-asr" || options.sttLibrary == "auto" && options.language == "ru"
               ) oldAttrs.optional-dependencies.onnx_asr
               ++ optionals (
-                options.sttLibrary == "sherpa-onnx" || options.sttLibrary == "auto" && options.language == "en"
+                options.sttLibrary == "sherpa" || options.sttLibrary == "auto" && options.language == "en"
               ) oldAttrs.optional-dependencies.sherpa
               ++ optionals (options.sttLibrary == "transformers") oldAttrs.optional-dependencies.transformers;
           });
