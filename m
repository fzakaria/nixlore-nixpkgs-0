From: "Shinyzenith" <Shinyzenith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swhkd: add package and module
Date: Fri, 26 Apr 2024 19:51:34 +0000
Message-ID: <306159.c2080032440@nixpkgs.nixlore.dev>
In-Reply-To: <306159@nixpkgs.nixlore.dev>
References: <306159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306159#issuecomment-2080032440
X-GitHub-Login: Shinyzenith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what about opening all the device files as root, opening the socket, then using `setuid()` to drop all filesystem permissions? since permissions are only checked when opening files, not when writing to them, that seems like it would work fairly well, as long as none of the libraries you depend on want to create tempfiles or something similar.

This could work ( needs testing obviously ) but the doubt remains of which user to de-escalate to...we need to know the invoking UID to avoid some nasty CVE's.
