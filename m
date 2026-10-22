From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 155.0.8059.84 -> 156.0.8078.47
Date: Thu, 22 Oct 2026 18:12:34 +0000
Message-ID: <576960.c6347887170@nixpkgs.nixlore.dev>
In-Reply-To: <576960@nixpkgs.nixlore.dev>
References: <576960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576960#issuecomment-6347887170
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

chromium.googlesource.com has been less reliable lately, probably because it struggles to keep up against the flood of abusive crawlers and bots, if I had to guess. Smaller service degradations are usually fixed before h.n.o tries to fetch the tarballs. Major version bumps with many uncached tarballs are at much greater risk. I am sure there are many more such incidents, that I don't know of.

This particular issue you are having is peculiar and has been ongoing since at least yesterday. I am able to reproduce it. You can work around this by passing `--header "Cookie: gi=0"` to `curl` though.

Depending on your nix implementation, you can pass the required header via the impure `NIX_CURL_FLAGS` environment variable to your demon by using `systemctl edit --runtime` like so:

```ini
# /run/systemd/system/nix-daemon@.service.d/override.conf
[Service]
Environment="NIX_CURL_FLAGS=--header=Cookie:gi=0"
```

Let's just hope this will be resolved as usual before h.n.o hits it.
