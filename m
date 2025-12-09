From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: mark insecure
Date: Tue, 09 Dec 2025 07:31:37 +0000
Message-ID: <469163.c3630777137@nixpkgs.nixlore.dev>
In-Reply-To: <469163@nixpkgs.nixlore.dev>
References: <469163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469163#issuecomment-3630777137
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This CVE has been marked Rejected in the CVE List

Good spot. Even without that, I was already drafting a response for why this CVE doesn't affect nexusmods-app:

---

After reviewing the issue:

- [CVE-2025-65955](https://github.com/advisories/GHSA-q3hc-j9x5-mp9m) affects the **Magick++ C++ API**, specifically `Options::fontFamily()`.
- As noted by the upstream Magick.NET maintainer in https://github.com/dlemstra/Magick.NET/issues/1937:
  > This does not affect Magick.NET because it’s happening in the C++ part of the library that I am not using.

- NM.A itself only uses Magick.NET through its managed .NET interfaces and does not invoke the vulnerable C++ API directly.
- Build-time usage of the `magick` CLI in the Nix package (for icon generation) also does **not** expose the vulnerable code path.

Given this, it seems that `nexusmods-app` is not affected by the CVE, despite bundling the affected Magick++. I don't think we need to mark the package as insecure.

---

Thanks @dotlambda for highlighting the issue regardless!
