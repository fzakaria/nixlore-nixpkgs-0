From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdlib: fails to build
Date: Sat, 28 Feb 2026 13:55:07 +0000
Message-ID: <494322.c3977199505@nixpkgs.nixlore.dev>
In-Reply-To: <494322@nixpkgs.nixlore.dev>
References: <494322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494322#issuecomment-3977199505
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I built it successfully on linux at master
(6dad0a079090340ccdf0cd133980c23561e0c24e).
Your error is from:

    template <class T, typename = std::enable_if_t<std::is_convertible<T, int64>::value>>
    UserId(T user_id) = delete;

where int64 is std::int64_t, which is long long on macos that doesn't
match int64 overload.

Well, pr is wellcome.
