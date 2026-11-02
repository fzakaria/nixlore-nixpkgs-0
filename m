From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd/tpm2: ensure systemd-pcrextend.socket is pulled in
Date: Mon, 02 Nov 2026 21:09:16 +0000
Message-ID: <582268.r5743279606@nixpkgs.nixlore.dev>
In-Reply-To: <582268@nixpkgs.nixlore.dev>
References: <582268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582268#pullrequestreview-5743279606
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This doesn't make sense as a solution. For one thing, `cryptsetup-pre.target` is not pulled in by any other unit by default, so it would be really bizarre for us to be pulling it in by default because of socket units of all things. But furthermore, if this was necessary, it would be necessary upstream as well, and should be considered an upstream issue. Maybe that's the case, but we need to prove that and file an upstream issue that we can link to in our workaround. I suspect that either this *is* an upstream bug and the solution is something other than ordering before `cryptsetup-pre.target`, or this *is not* an upstream bug and the real problem is that NixOS is leaving out some unit that resolves the necessary ordering or something like that.
