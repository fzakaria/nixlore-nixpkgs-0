From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memos: init module
Date: Fri, 29 Aug 2025 19:51:55 +0000
Message-ID: <426687.rc2311037304@nixpkgs.nixlore.dev>
In-Reply-To: <426687.patch.ad0a9957f583@nixpkgs.nixlore.dev>
References: <426687@nixpkgs.nixlore.dev> <426687.patch.ad0a9957f583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426687#discussion_r2311037304
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
> @@ -0,0 +1,175 @@
> [...]
> +        ProtectKernelLogs = true;
> +        SystemCallArchitectures = "native";
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        RestrictSUIDSGID = true;
> +        ExecStart = "${lib.getExe cfg.package} --mode ${cfg.mode} --addr ${cfg.address} --port ${toString cfg.port} --data ${cfg.dataDir} --driver ${cfg.driver} ${
> +          if cfg.dsn != null then " --dsn ${cfg.dsn}" else ""
> +        }";

We need to ensure string syntax (etc) gets properly escaped, since we don's know how options like `cfg.data` will be defined by users. We want it to work as the user intended, even if their data directory includes weird characters like `"`.

One way to do that is using [`lib.strings.escapeShellArgs`](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.strings.escapeShellArgs), which also means we don't need to `toString` the numeric options:

```suggestion
        ExecStart = lib.escapeShellArgs (
          [
            (lib.getExe cfg.package)
            "--mode"
            cfg.mode
            "--addr"
            cfg.address
            "--port"
            cfg.port
            "--data"
            cfg.dataDir
            "--driver"
            (cfg.driver)
          ]
          ++ lib.optionals (cfg.dsn != null) [
            "--dsn"
            cfg.dsn
          ]
        );
```

---

Also, a tip for future code: `if ... then "foo" else ""` can be simplified to `lib.optionalString (...) "foo"`.
