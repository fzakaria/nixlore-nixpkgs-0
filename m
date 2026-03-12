From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Thu, 12 Mar 2026 00:10:02 +0000
Message-ID: <478109.c4043018511@nixpkgs.nixlore.dev>
In-Reply-To: <478109@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#issuecomment-4043018511
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### Limitations of containers
> [,..]
>     * Containers cannot run `setuid` wrappers.

to help others running into similar issues, this limitation required me to adjust a test using `sudo -u <user> <command>` to run a command as a non-root user to instead use `runuser <user> -c '<command>'`, given `users.users.<user>.isNormalUser = true`.
