From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eventsourcingdb: init at 1.2.0
Date: Sat, 17 Jan 2026 03:32:06 +0000
Message-ID: <473262.rc2700593653@nixpkgs.nixlore.dev>
In-Reply-To: <473262.rc2696771810@nixpkgs.nixlore.dev>
References: <473262@nixpkgs.nixlore.dev> <473262.rc2696771810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473262#discussion_r2700593653
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/eventsourcingdb/package.nix b/pkgs/by-name/ev/eventsourcingdb/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  pname = "eventsourcingdb";
> +  version = "1.2.0";
> +
> +  src =
> +    let
> +      srcs = {
> +        x86_64-linux = fetchurl {
> +          url = "https://web.archive.org/web/20251223112723/https://eventsourcingdb.s3.fr-par.scw.cloud/eventsourcingdb-linux-amd64";

Yes, please offer stable-content download links; that makes everyone's lives easer.  
Doesn't much matter where or how either. If you can give us a plain old http directory or S3 bucket that contains all the versions and will continue to do so in the future, we're good.

Trying to extract the binary from a stable-content Docker image isn't a blocker per-se. More of a "hm, isn't there a better way? Could you try that instead?" kind of thing. (See the linked issue for context.)

The necessity to import remote content in a content-addressed manner is a fundamental principle in Nix. If we were allowed to use `latest`, we could get two entirely different results at different points in time; breaking reproducibility. It's like pinning an image to a tag in Docker, just turned up to 11.
