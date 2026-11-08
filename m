From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: link libxcrypt when not using PAM
Date: Sun, 08 Nov 2026 10:26:43 +0000
Message-ID: <584802.c6720343707@nixpkgs.nixlore.dev>
In-Reply-To: <584802@nixpkgs.nixlore.dev>
References: <584802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584802#issuecomment-6720343707
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This logic sounds fine to me (though we should comment it).

Re: Kerberos, maybe we should shuffle the openssh packages a little:

- programs.ssh.package = openssh = opensshWithKerberos
- services.openssh.package = opensshWithoutKerberos

I don't think this would be breaking and we'd still be disabling Kerberos on the server, which is the point.
