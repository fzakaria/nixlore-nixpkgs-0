From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] music-assistant: 2.8.7 -> 2.9.4
Date: Sun, 14 Jun 2026 14:25:00 +0000
Message-ID: <523179.c4702031927@nixpkgs.nixlore.dev>
In-Reply-To: <523179@nixpkgs.nixlore.dev>
References: <523179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523179#issuecomment-4702031927
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We (mostly me) decided on disabling default enablement here.

```patch
diff --git a/music_assistant/mass.py b/music_assistant/mass.py
index 5e35a9dd3..d61a74980 100644
--- a/music_assistant/mass.py
+++ b/music_assistant/mass.py
@@ -896,6 +896,7 @@ class MusicAssistant:
         default_providers_setup = set(self.config.get(CONF_DEFAULT_PROVIDERS_SETUP))
         changes_made = False
         for default_provider, require_mdns, precondition in DEFAULT_PROVIDERS:
+            continue
             if default_provider in default_providers_setup:
                 # already processed/setup before, skip
                 continue
```
