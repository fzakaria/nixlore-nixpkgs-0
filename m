From: "proski" <proski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Switch Prometheus to RFC42
Date: Wed, 14 Jan 2026 07:45:16 +0000
Message-ID: <471743.c3748246926@nixpkgs.nixlore.dev>
In-Reply-To: <471743@nixpkgs.nixlore.dev>
References: <471743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471743#issuecomment-3748246926
X-GitHub-Login: proski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was about to submit a PR to suppress an empty rules file when `rules` is an empty list (default) and `ruleFiles` is set. It's quite annoying to find two rule files with cryptic referenced in the prometheus config, and one of them (you never know which) turns out to be empty.

It looks like this PR would take care of it by eliminating the `rules` option. It would be great to avoid duplication of options. But I'm not sure what's the expected timeline is for this PR. Please advice if I still should go ahead with my PR.

It's a one line change actually:

```diff
diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
index 35fb022631e0..d6915232af40 100644
--- a/nixos/modules/services/monitoring/prometheus/default.nix
+++ b/nixos/modules/services/monitoring/prometheus/default.nix
@@ -66,7 +66,7 @@ let
     rule_files = optionals (!(cfg.enableAgentMode)) (
       map (promtoolCheck "check rules" "rules") (
         cfg.ruleFiles
-        ++ [
+        ++ optionals (builtins.length cfg.rules != 0) [
           (pkgs.writeText "prometheus.rules" (concatStringsSep "\n" cfg.rules))
         ]
       )
```
