From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Fri, 27 Feb 2026 17:07:07 +0000
Message-ID: <494583.c3974049964@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-3974049964
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest push includes the *jmespath* and *xmltodict* libs, and also fixes the python path meaning the libs actually load again.
(of course `diskprediction_local` is not working, but since Numpy/SciPy aren't happy about PyO3)

Other than that the tests are running smooth as butter, and personally I think the (Nix) code changes significantly improve the code quality in terms of being able to maintain the package (given how many overrides and removed packages Ceph usually needs in nixpkgs).

On that note, feel free to nitpick all of the code to your heart's content, the structure as it is now is sort of what I was eluding to earlier, now it's just about untangling the smaller messes in there that could be streamlined or which aren't according to our best practices.
Overriding individual libraries should be relatively easy now, patches should apply properly to C++ and Python code, etc..
The dependencies, especially the python libraries, should be double checked to make sure none are missing, and of course deploying this thing to something with actual data (not production data please) would help.

I'll mark the PR as ready for review, but please note that it is **not ready for merging** just yet.
