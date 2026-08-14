From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/act: init
Date: Fri, 14 Aug 2026 04:29:25 +0000
Message-ID: <549034.rc3781117106@nixpkgs.nixlore.dev>
In-Reply-To: <549034.rc3713452695@nixpkgs.nixlore.dev>
References: <549034@nixpkgs.nixlore.dev> <549034.rc3713452695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549034#discussion_r3781117106
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/act.nix b/nixos/modules/programs/act.nix
> @@ -0,0 +1,26 @@
> [...]
> +{
> +  options.programs.act = {
> +    enable = lib.mkEnableOption "act";
> +    package = lib.mkPackageOption pkgs "act" { };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];

I did some testing and it looks like act is working fine without `DOCKER_HOST` set.  I think that's because act's `GetDockerClient` uses docker's `client.FromEnv`, which falls back to the default socket `unix:///var/run/docker.sock` when `DOCKER_HOST` is not set.  `virtualisation.podman.dockerSocket.enable` also creates `/run/docker.sock` as a symlink to podman's socket, so the default path already points at the podman-compatible socket.  I don't think setting `DOCKER_HOST` is necessary.
