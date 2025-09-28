From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapnik: 4.1.1 -> 4.1.2
Date: Sun, 28 Sep 2025 17:42:48 +0000
Message-ID: <446919.c3343966940@nixpkgs.nixlore.dev>
In-Reply-To: <446919@nixpkgs.nixlore.dev>
References: <446919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446919#issuecomment-3343966940
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a problem with python-mapnik: 

- the version that should work with mapnik is probably the latest master (or nearly)
- this version now depends on pybind11 >= 3.0.0 (well 3.0.1 for the latest)
- then I'd need to update pybind11 in nixpkgs from 2.13.6 to 3.0.1
- this new pybind11 version has scikit-build-core as build backend
- but scikit-build-core *itself* depends on pybind11, which causes an infinite recursion when evaluating...

Is there a way around that?
