From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: 3.2.32 -> 3.2.34
Date: Thu, 01 Oct 2026 05:12:17 +0000
Message-ID: <564893.r5375219758@nixpkgs.nixlore.dev>
In-Reply-To: <564893@nixpkgs.nixlore.dev>
References: <564893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564893#pullrequestreview-5375219758
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As noted above, this currently fails to build. Here is a concrete suggestion for the `fetchqq` block; each change mirrors what `fetchurl` itself does:

```diff
   fetchqq =
     {
       url,
       hash,
     }:
-    runCommandLocal "qq-${version}-src"
+    runCommandLocal (baseNameOf url)
       {
         outputHash = hash;
-        outputHashAlgo = "sha256";
         outputHashMode = "flat";
         nativeBuildInputs = [
           curl
           jq
           cacert
         ];
       }
       ''
         # https://github.com/flathub/com.qq.QQ/issues/274#issuecomment-5512982615
         signedUrl=$(
-          curl -fsS -X POST "https://im.qq.com/http2rpc/gotrpc/noauth/trpc.qqntv2.urlsign.UrlSign/GetSign" \
+          curl -fsS --retry 3 -X POST "https://im.qq.com/http2rpc/gotrpc/noauth/trpc.qqntv2.urlsign.UrlSign/GetSign" \
             -H "Content-Type: application/json" \
             -H 'x-oidb: {"uint32_command":"0x9b8e","uint32_service_type":1}' \
             -d "{\"url\":\"${url}\"}" | jq -er '.data.url'
         )
-        curl -s -o "$out" "$signedUrl"
+        curl -fL --retry 3 -o "$out" "$signedUrl"
       '';
```

- `baseNameOf url` keeps the `.deb`/`.dmg` suffix so `unpackPhase` finds the right hook; `fetchurl` names FODs this way by default (`pkgs/build-support/fetchurl/default.nix`).
- `outputHash` is already SRI, and `fetchurl` sets `outputHashAlgo = null` for SRI, so the `outputHashAlgo = "sha256"` line is redundant.
- `--fail`/`--location`/`--retry` are what `fetchurl`'s builder uses (`pkgs/build-support/fetchurl/builder.sh`). `-f` turns a failed/expired sign into a clear HTTP error instead of a confusing hash mismatch. (`--retry-all-errors` is optional; the fetchurl builder passes it.)

With these changes the package builds locally.

Minor, not code: the PR body still says `3.2.32 -> 3.2.33 (Linux) / 7.0.0 -> 7.0.1 (macOS)`, while `sources.nix` now has `3.2.34` / `7.0.2`.

_Disclosure: produced with AI assistance (OpenCode / DeepSeek V4.1 Flash)._
