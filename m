From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] electron_45: init at 45.2.1
Date: Sat, 31 Oct 2026 12:50:26 +0000
Message-ID: <578912.c6543580744@nixpkgs.nixlore.dev>
In-Reply-To: <578912@nixpkgs.nixlore.dev>
References: <578912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578912#issuecomment-6543580744
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To successfully use electron `update.py` this workaround was required:
```
# hack workaround for https://issues.chromium.org/issues/576745302
systemd.services.nix-daemon.serviceConfig.Environment = "NIX_CURL_FLAGS=--header=Cookie:gi=0";
systemd.services."nix-daemon@".serviceConfig.Environment = "NIX_CURL_FLAGS=--header=Cookie:gi=0";
```
Related comment: https://github.com/NixOS/nixpkgs/pull/576960#issuecomment-6347887170
