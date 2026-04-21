From: "Kruemmelspalter" <Kruemmelspalter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autokuma: init module
Date: Tue, 21 Apr 2026 15:05:34 +0000
Message-ID: <509610.rc3118409351@nixpkgs.nixlore.dev>
In-Reply-To: <509610.rc3118331536@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev> <509610.rc3118331536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610#discussion_r3118409351
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/autokuma.nix b/nixos/tests/autokuma.nix
> @@ -0,0 +1,83 @@
> [...]
> +    machine.succeed("echo \"insert into user (username, password) values ('admin', '\\$2a\\$10\\$hw5bVN4WbMz1aBr98SJ34.jcihp9bor3lzjYtewtHuudayasapzrW');\" | sqlite3 /var/lib/uptime-kuma/kuma.db");
> +    # machine.succeed("echo 'select * from user;' | sqlite3 /var/lib/uptime-kuma/kuma.db")
> +
> +    machine.wait_for_unit("docker.service")
> +    machine.wait_for_unit("docker.socket")
> +    machine.succeed("tar cv --files-from /dev/null | docker import - scratchimg")
> +    machine.succeed(
> +        "docker run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin --label 'kuma.docker-whoami.http.name=dockertest' --label 'kuma.docker-whoami.http.url=http://example.com/' scratchimg /bin/sleep 20"

stole it from nixos/tests/docker.nix ^^
