From: "sadorowo" <sadorowo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] invidious: pass configuration in INVIDIOUS_CONFIG as YAML
Date: Mon, 06 Oct 2025 17:31:00 +0000
Message-ID: <448855.c3372992805@nixpkgs.nixlore.dev>
In-Reply-To: <448855@nixpkgs.nixlore.dev>
References: <448855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448855#issuecomment-3372992805
X-GitHub-Login: sadorowo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I realized that I am a little dumb, from the beginning I have had `invidious_companion` in wrong format. It should be ARRAY, not a single object:
```diff
settings = {
-  invidious_companion.private_url = "http://127.0.0.1:8282";
+  invidious_companion = [
+    { private_url = "http://127.0.0.1:8282/companion"; }
+  ];
};
```
It must be like that because that's how Invidious expect these values in the config:
```diff
invidious_companion:
-  private_url: https://1.2.3.4:1234
+  - private_url: https://1.2.3.4:1234/companion
```
I've tested my PR, and with these changes everything is still working fine.
I think we can go ahead and merge it especially since Invidious uses YAML as its native configuration format, and I couldn't find a single example on GitHub where `INVIDIOUS_CONFIG` is provided in JSON.

I've kept the settings and other merged files in JSON for simplicity. Changing that would either require users to rewrite their entire configs in YAML (very bad), or force us to duplicate code - using `jq` for `<25.11` and `yq-go` for `>=25.11`

It's up to you to decide.

Edit: and by the way, I could have simplified this entire PR into changing one line + typo (`invidous` -> `invidious`):
```diff
- export INVIDIOUS_CONFIG="$(${pkgs.jq}/bin/jq -s 'reduce .[] as $item ({}; . * $item)' <<<"''${configParts[*]}")"
+ mergedConfig="$(${pkgs.jq}/bin/jq -s 'reduce .[] as $item ({}; . * $item)' <<<"''${configParts[*]}")"
+ export INVIDIOUS_CONFIG=$(echo "$mergedConfig" | ${pkgs.yq-go}/bin/yq -P)
```
