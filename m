From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/activation: fix handling of user activation
Date: Sun, 17 May 2026 08:10:40 +0000
Message-ID: <521094.c4469857923@nixpkgs.nixlore.dev>
In-Reply-To: <521094@nixpkgs.nixlore.dev>
References: <521094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521094#issuecomment-4469857923
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco sent it to me yesterday, I was too tired to react.

So, my current understanding is that both PRs have different fixes that are both correct (yours respects the X-* directives for migrated units), mine makes sure dbus-broker isn't considered migrated in the first place (the logic only checks for things in /etc, this however isn't the case for anything coming from `systemd.packages`).

Both fix the immediate symptom, mine also makes sure that user activation scripts are only being run once per switch.
