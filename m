From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: fix darwin env regression by disabling singleBinary
Date: Sun, 02 Nov 2025 04:27:23 +0000
Message-ID: <457703.c3477442154@nixpkgs.nixlore.dev>
In-Reply-To: <457703@nixpkgs.nixlore.dev>
References: <457703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457703#issuecomment-3477442154
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding my datapoint that coreutils env from MacPorts (v9.5) exhibits the same behavior described in that issue, namely:

```
/opt/local/bin/genv -i /usr/bin/env        # (empty)
/opt/local/bin/genv -i /opt/local/bin/genv # has __CF_USER_TEXT_ENCODING
/usr/bin/env -i /opt/local/bin/genv        # has __CF_USER_TEXT_ENCODING
```
