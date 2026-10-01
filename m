From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chatgpt: support linux
Date: Thu, 01 Oct 2026 03:28:38 +0000
Message-ID: <551713.c5924135344@nixpkgs.nixlore.dev>
In-Reply-To: <551713@nixpkgs.nixlore.dev>
References: <551713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551713#issuecomment-5924135344
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The launcher also needs to expose `tectonic` in its writable resource cache. In 26.928.21956 the executable is at `resources/tectonic/tectonic`, but the launcher points `CODEX_ELECTRON_BUNDLED_PLUGINS_RESOURCES_PATH` at the cache. Adding it to `requiredResourcePaths` preserves that layout:

```diff
     done
+    if [[ -d "$CHATGPT_RESOURCES_SOURCE/tectonic" ]]; then
+      requiredResourcePaths+=("$CHATGPT_RESOURCES_SOURCE/tectonic")
+    fi

     if [[ ! -f "$resourcesPath/.complete" ]]; then
```

Verified with isolated cold and warm caches: both resolve and execute the bundled Tectonic 0.17.0.
