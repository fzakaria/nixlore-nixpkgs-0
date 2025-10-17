From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make activation scripts scalable by splitting them
Date: Fri, 17 Oct 2025 21:25:05 +0000
Message-ID: <433509.c3417286259@nixpkgs.nixlore.dev>
In-Reply-To: <433509@nixpkgs.nixlore.dev>
References: <433509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433509#issuecomment-3417286259
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe this does not relate to the general problem of the global system activation script being too large

The argument is not that you should use systemd to manage users. The argument is that you should use systemd to do the things you currently do in activation scripts. This feature is currently only available by setting `services.userborn.enable = true;` because only then sops-nix and age-nix will actually use systemd instead of activation scripts for managing secrets.

Your problem already completely goes away if you use Userborn and thus systemd tools instead of activation scripts.

I personally think we should completely get rid of activation scripts because they are a bad abstraction. I'm not necessarily blocking this but I'm not convinced it's valuable to double down on activation scripts.
