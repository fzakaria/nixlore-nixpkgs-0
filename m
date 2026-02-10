From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: set config group for service user
Date: Tue, 10 Feb 2026 19:11:49 +0000
Message-ID: <484438.rc2789750900@nixpkgs.nixlore.dev>
In-Reply-To: <484438.patch.d462c4dd2cca@nixpkgs.nixlore.dev>
References: <484438@nixpkgs.nixlore.dev> <484438.patch.d462c4dd2cca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484438#discussion_r2789750900
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix

```suggestion
  users = lib.mkMerge (
    lib.mapAttrsToList (
      name: conf:
      lib.mkIf (conf.user == redisName name && conf.group == redisName name) {
        users."${redisName name}" = {
          description = "System user for the redis-server instance ${name}";
          isSystemUser = true;
          group = redisName name;
        };
        groups."${redisName name}" = { };
      }
    ) enabledServers
  );
```

Maybe like this?

The descriptions for the servers' `user` and `group` options would have to be changed too.
