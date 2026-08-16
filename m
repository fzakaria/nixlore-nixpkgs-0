From: "usovalx" <usovalx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udp514-journal: new package and module - forwarding remote logs to journal.
Date: Sun, 16 Aug 2026 00:03:15 +0000
Message-ID: <461073.rc3790551424@nixpkgs.nixlore.dev>
In-Reply-To: <461073.rc3762162272@nixpkgs.nixlore.dev>
References: <461073@nixpkgs.nixlore.dev> <461073.rc3762162272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461073#discussion_r3790551424
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/udp514-journal.nix b/nixos/tests/udp514-journal.nix
> @@ -0,0 +1,18 @@
> [...]
> +  nodes.machine = {
> +    services.udp514-journal.enable = true;
> +  };
> +
> +  testScript = ''
> +    start_all()
> +
> +    machine.wait_for_unit("udp514-journal.service");

Did a bit simpler - using `nc` to send a test log to localhost
