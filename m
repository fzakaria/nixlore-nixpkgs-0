From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "sssd: 2.9.7 -> 2.11.1"
Date: Tue, 30 Sep 2025 07:16:01 +0000
Message-ID: <446576.c3350344932@nixpkgs.nixlore.dev>
In-Reply-To: <446576@nixpkgs.nixlore.dev>
References: <446576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446576#issuecomment-3350344932
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can this be reconsidered? sssd 2.11.1 breaks Active Directory for previously joined machines and prevents joining new machines.

Hi,

Yes breakage have been fixed here : https://github.com/NixOS/nixpkgs/pull/446589

Here's some additional information:
You experienced normal behavior with version 2.11.1 SSSD crashes.
And those in loops because it doesn't have what it needs.
There's also a parameter it doesn't want, so I removed it from the module.
And there's a new execution mode that wasn't respected.
Because the module launches sssd as root, but the new version launches as the sssd user; this has also been fixed.

You can see tracking here :
https://nixtracker.ynh.ovh/pr/446589

Best Regards
