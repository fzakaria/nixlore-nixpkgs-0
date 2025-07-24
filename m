From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapidraw: init at 1.2.12
Date: Thu, 24 Jul 2025 02:58:13 +0000
Message-ID: <425819.c3111785726@nixpkgs.nixlore.dev>
In-Reply-To: <425819@nixpkgs.nixlore.dev>
References: <425819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425819#issuecomment-3111785726
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
warning: RapidRAW@0.0.0: Could not find ONNX Runtime library at /build/source/target/x86_64-unknown-linux-gnu/release/libonnxruntime.so. It might be copied on a subseq
```

And there are `libonnxruntime.dylib` and `onnxruntime.dll` in `$out/lib/RapidRAW/resources`. idk why it looks like that. So `ORT_DYLIB_PATH` points to a non-existent library.

"Open Folder" crashes the app.

```
(rapidraw:129958): GLib-GIO-ERROR **: 10:56:46.783: No GSettings schemas are installed on the system
```

It's because `gappsWrapperArgs` doesn't exist in `postInstall`. Might consider moving that to `postFixup`.
