From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lean4: pin cmake deps via cmake-content.json; add updateScript
Date: Thu, 02 Jul 2026 15:49:40 +0000
Message-ID: <537536.c4867633186@nixpkgs.nixlore.dev>
In-Reply-To: <537536@nixpkgs.nixlore.dev>
References: <537536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537536#issuecomment-4867633186
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > actually maps very naturally into the Nixpkgs model
>
> That may be true, but today it's a PITA to work with

The general solution is to refactor the dependencies (and the way they're consumed) to make them `find_package()`-able. This is compatible with `FetchContent`, which has a short circuit for when the would-be-fetched artifact is already provided by a `*Config.cmake` or a `find*.cmake`
