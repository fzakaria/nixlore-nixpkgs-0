From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyopenjtalk-plus: init at 0.4.1.post9, enable japanese support on piper-tts
Date: Tue, 25 Aug 2026 16:36:41 +0000
Message-ID: <556403.c5413579608@nixpkgs.nixlore.dev>
In-Reply-To: <556403@nixpkgs.nixlore.dev>
References: <556403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556403#issuecomment-5413579608
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, so I did a little bit of testing, and it turns out we can fetch all 3 model files directly via git LFS.

I also edited the patch so that we can directly substitute the model_dir into it via `replaceVars`

```nix
  tsqyomiModelDir = fetchgit {
    url = "https://huggingface.co/tsukumijima/tsqyomi-models";
    rev = "680596dd2ad2bad59ee5db3741e197cfce79f9b4";
    fetchLFS = true;
    rootDir = "v4";
    hash = "sha256-pOUnXml1QlpTthC48DBPb2iziOmAu4/9gb0trGItNTE=";
  };

  patches = [
    (replaceVars ./tsqyomi_model_dir.patch {
      model_dir = finalAttrs.tsqyomiModelDir;
    })
  ];

  postPatch = ''
    grep -q ${finalAttrs.tsqyomiModelDir.rev} pyopenjtalk/tsqyomi/model.py || (echo "wrong model rev in nix package" && exit 1)
  '';
```

```patch
diff --git a/pyopenjtalk/tsqyomi/model.py b/pyopenjtalk/tsqyomi/model.py
index 5bbdb0a..3c4825b 100644
--- a/pyopenjtalk/tsqyomi/model.py
+++ b/pyopenjtalk/tsqyomi/model.py
@@ -636,6 +636,8 @@ def load_model(
         _is_model_loading = True
 
     try:
+        if model_dir is None:
+            model_dir = "@model_dir@"
         # ローカル配置のモデルも Hub 配布のモデルも同じ ONNX 検証を行う
         if model_dir is not None:
             directory = Path(model_dir)
```
