From: "attoknot" <attoknot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: 25.09.4 -> 26.08, fix build
Date: Sat, 01 Aug 2026 20:40:33 +0000
Message-ID: <545869.c5153322411@nixpkgs.nixlore.dev>
In-Reply-To: <545869@nixpkgs.nixlore.dev>
References: <545869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545869#issuecomment-5153322411
X-GitHub-Login: attoknot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed these build-related changes in 26.08:

- the upstream python version is still at 3.13
- new transitive python dep `asgiref`
- `/share` stuff has been moved to [this weird path][1]
- they added `libminizip1` [to the CI][4], but it is already in anki's closure and it is building fine
- they removed `qt6-base-dev` and `qt6-base-private-dev` from the [release CI][2], but qt6 is not in `nativeBuildInputs`, so no need to change anything
- the ci uses [cargo-llvm-cov][3] but it is for coverage and not for building or testing

Updated the PR to 26.08. It is building and I used the app without issues.

[1]: https://github.com/ankitects/anki/tree/666c2c64d4a1772c03948f5b667438da63ddaa76/qt/installer/linux-template/%7B%7B%20cookiecutter.format%20%7D%7D/%7B%7B%20cookiecutter.app_name%20%7D%7D
[2]: https://github.com/ankitects/anki/blob/26.08/.github/workflows/release.yml
[3]: https://github.com/ankitects/anki/blob/26.08/.github/workflows/ci.yml#L101
[4]: https://github.com/ankitects/anki/blob/26.08/.github/actions/setup-anki/action.yml
