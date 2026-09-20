From: "MEXAHOTABOP" <MEXAHOTABOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Sun, 20 Sep 2026 11:47:33 +0000
Message-ID: <535319.c5749599166@nixpkgs.nixlore.dev>
In-Reply-To: <535319@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#issuecomment-5749599166
X-GitHub-Login: MEXAHOTABOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Crowdsec parsers are sensitive to used locale/language, which can cause problems in non English systems.
In https://github.com/crowdsecurity/crowdsec/blob/master/build/debian/crowdsec.service this is solved by using C locale/lang
In my system i used:
  systemd.services.crowdsec = {
    environment = {
      LANG="C";
      LC_ALL="C";
    };
  };
With is solved problem with logs from journalctl acquisition
