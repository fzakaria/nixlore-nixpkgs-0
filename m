From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat: fix rendering with non-C numeric locales
Date: Tue, 08 Dec 2026 01:07:09 +0000
Message-ID: <539457.r6232383069@nixpkgs.nixlore.dev>
In-Reply-To: <539457@nixpkgs.nixlore.dev>
References: <539457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539457#pullrequestreview-6232383069
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, thanks! Just double-checked this against the current Linux binary (`4.1.13.29`) with the help of gemini-4-neon, and it checks out:

WeChat calls `setlocale(LC_ALL, "")` on startup (in `main` and `QCoreApplicationPrivate::initLocale`) without ever resetting `LC_NUMERIC`. Since its statically linked Skia SVG parser (`SkParse::FindScalar` / `FindScalars`, used by `SkParsePath::FromSVGString` and `SkSVGAttributeParser`) relies on locale-sensitive `strtod()`, any locale using decimal commas breaks SVG parsing for pretty much all the embedded UI assets (icons, window controls, chat bubbles, etc.).
