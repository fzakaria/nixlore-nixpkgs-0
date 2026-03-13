From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mullvad-vpn: lower service logging verbosity
Date: Fri, 13 Mar 2026 22:10:28 +0000
Message-ID: <499507.c4058278775@nixpkgs.nixlore.dev>
In-Reply-To: <499507@nixpkgs.nixlore.dev>
References: <499507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499507#issuecomment-4058278775
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, do you think it might be a better idea to change upstream's `-v` flag parsing code? I suppose people assume 0 `-v` flags is Error level, which is likely why the `-v` flag was originally present in this service.

Upstream's code:
```rs
    let log_level = match app.verbosity {
        0 => log::LevelFilter::Info,
        1 => log::LevelFilter::Debug,
        _ => log::LevelFilter::Trace,
    };
```
