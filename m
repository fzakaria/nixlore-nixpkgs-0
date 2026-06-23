From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scanf %mc off-by-one heap buffer overflow
Date: Tue, 23 Jun 2026 14:42:36 +0000
Message-ID: <512409.c4780395784@nixpkgs.nixlore.dev>
In-Reply-To: <512409@nixpkgs.nixlore.dev>
References: <512409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512409#issuecomment-4780395784
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, this "critical" thing was an advisory that was published without a patch on _any_ glibc branch and the advisory states that this is massively limited:

```
The latter point has to
take into account malloc's particular chunk size rounding process.  The
"%[width]mc" format specififer does not appear to have notable use in
major Linux-based OS distributions, due to which the real world impact
may be limited to bespoke use cases.
```

To me this shows again how CVSS is a flawed metric and I think the way glibc communicated this in the first place means it's either a low-severity thing in terms of impact or their security processes deteriorated which seems like the greater issue here than NixOS infra to me.
