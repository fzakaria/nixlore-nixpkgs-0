From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd/tpm2: ensure systemd-pcrextend.socket is pulled in
Date: Mon, 02 Nov 2026 22:21:00 +0000
Message-ID: <582268.c6589937949@nixpkgs.nixlore.dev>
In-Reply-To: <582268@nixpkgs.nixlore.dev>
References: <582268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582268#issuecomment-6589937949
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco The idea was to ensure that `systemd-pcrextend.socket` is up by the time `systemd-cryptsetup` is invoked, but indeed just having `wantedBy = [ "cryptsetup.target" ];` seems to be enough. At least it causes the test to pass - I haven't tried this one on actual hardware yet, but don't have any reason to assume that it wouldn't also work.

Looking at the [unit file](https://github.com/systemd/systemd/blob/main/units/systemd-pcrextend.socket), I'm also leaning toward this being an upstream issue, since the `WantedBy` directly conflicts with the intended functionality of `tpm2-measure-pcr` (or at least it seems that way) :thinking:
