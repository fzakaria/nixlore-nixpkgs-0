From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: prepare the removal of some patches
Date: Tue, 17 Feb 2026 13:17:11 +0000
Message-ID: <488523.c3914660278@nixpkgs.nixlore.dev>
In-Reply-To: <488523@nixpkgs.nixlore.dev>
References: <488523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488523#issuecomment-3914660278
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nikstur I checked further and this appears to happen only when calling `systemd-run`:

https://github.com/NixOS/nixpkgs/blob/b2bb8b193452471b312f47a8f307358590edec7d/nixos/modules/services/web-apps/dawarich.nix#L166-L184

Test failure:

https://github.com/NixOS/nixpkgs/blob/b2bb8b193452471b312f47a8f307358590edec7d/nixos/tests/web-apps/dawarich.nix#L28

```
machine # [   89.767221] dawarich-sidekiq-all-start[1517]: I, [2026-02-16T16:18:56.065255 #1517]  INFO -- : done
machine # [   94.198290] systemd[1]: run-p1615-i1616.service: Main process exited, code=exited, status=1/FAILURE
machine # [   94.201407] systemd[1]: run-p1615-i1616.service: Failed with result 'exit-code'.
machine # [   94.205897] systemd[1]: run-p1615-i1616.service: Consumed 1.768s CPU time, 117.7M memory peak, 16.2M read from disk, 8K written to disk.
machine: output: /nix/store/a6y32cqnhhjxmapbk3h4awm442a0j8xc-dawarich-rails-unwrapped: line 3: systemd-creds: command not found
RailsPulse: Authentication is enabled but no authentication method is configured. This will deny all access.
OIDC: Not configured (missing OIDC_CLIENT_ID or OIDC_CLIENT_SECRET)
/nix/store/z8lfnqwl218nm3fcl15pp43cqwv3gima-ruby3.4-railties-8.0.3/lib/ruby/gems/3.4.0/gems/railties-8.0.3/lib/rails/application/configuration.rb:522:in 'Rails::Application::Configuration#secret_key_base=': `se
```

With the following diff the test passes again:
```diff
diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
index 9d2d83242fc18e..c44b518b266e8f 100644
--- a/nixos/modules/services/web-apps/dawarich.nix
+++ b/nixos/modules/services/web-apps/dawarich.nix
@@ -141,7 +141,7 @@ let
     SMTP_PASSWORD = cfg.smtp.passwordFile;
   };
   loadCredentialsIntoEnv = lib.concatMapAttrsStringSep "\n" (
-    name: _: ''export ${name}="$(systemd-creds cat ${name})"''
+    name: _: ''export ${name}="$(${lib.getExe' config.systemd.package "systemd-creds"} cat ${name})"''
   ) credentials;
   loadCredentials = lib.mapAttrsToList (name: path: "${name}:${path}") credentials;
```
