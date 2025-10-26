From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckstation: 0.1-9669 -> latest rolling release; fix build
Date: Sun, 26 Oct 2025 23:17:55 +0000
Message-ID: <456015.c3449003918@nixpkgs.nixlore.dev>
In-Reply-To: <456015@nixpkgs.nixlore.dev>
References: <456015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456015#issuecomment-3449003918
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I've also discovered that ffmpeg has to explicitly be set in the `LD_LIBRARY_PATH`  otherwise duckstation won't find it even if it is in `buildInputs`

```diff
+    qtWrapperArgs = [
+      "--prefix LD_LIBRARY_PATH : ${
+        (lib.makeLibraryPath [
+          ffmpeg_8-headless
+        ])
+      }"
+    ];
+
```

This has been applied.
