From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davis: 5.2.0 -> 5.3.0
Date: Sat, 01 Nov 2025 07:43:28 +0000
Message-ID: <457476.c3475905770@nixpkgs.nixlore.dev>
In-Reply-To: <457476@nixpkgs.nixlore.dev>
References: <457476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457476#issuecomment-3475905770
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release makes changes to the `IMAP_AUTH_URL` option:

Before

```env
IMAP_AUTH_URL={imap.gmail.com:993/imap/ssl/novalidate-cert}
```

After

```env
IMAP_AUTH_URL=imap.mydomain.com:993
IMAP_ENCRYPTION_METHOD=ssl
IMAP_CERTIFICATE_VALIDATION=false
```

We don't use this in the NixOS service. But users might be using it via the `services.davis.config` option. I'm not sure what to do about this. Do I add something to the release notes?
