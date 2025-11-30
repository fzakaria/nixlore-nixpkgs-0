From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.image: 2.16.1 -> 2.18.1
Date: Sun, 30 Nov 2025 05:36:32 +0000
Message-ID: <436671.r3521051778@nixpkgs.nixlore.dev>
In-Reply-To: <436671@nixpkgs.nixlore.dev>
References: <436671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436671#pullrequestreview-3521051778
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Upon further review, all failures seem related to opengl missing. I don't know if it is my environment or octavePackages.image, but I'm going to approve this for now so that the update can *finally* get into nixpkgs.

```
>>>>> processing /nix/store/fnac3bv00855p433fyni7amkl4ba14bl-octave-10.2.0-env/share/octave/octave_packages/image-2.18.1/montage.m
***** test
 im = uint8 (ones (2, 2, 1, 5)) .* reshape ([1 2 3 4 5], [1 1 1 5]);
 cdata = montage_cdata (im);
 expected = uint8 ([
   1 1 2 2 3 3
   1 1 2 2 3 3
   4 4 5 5 0 0
   4 4 5 5 0 0
 ]);
 assert (cdata, expected)
!!!!! test failed
unable to plot due to insufficient OpenGL support
***** test
 im = uint8 (ones (2, 4, 1, 6)) .* reshape ([1 2 3 4 5 6], [1 1 1 6]);
 cdata = montage_cdata (im);
 expected = uint8 ([
   1 1 1 1 2 2 2 2
   1 1 1 1 2 2 2 2
   3 3 3 3 4 4 4 4
   3 3 3 3 4 4 4 4
   5 5 5 5 6 6 6 6
   5 5 5 5 6 6 6 6
 ]);
 assert (cdata, expected)
!!!!! test failed
unable to plot due to insufficient OpenGL support
```

Reviewed-by: ravenjoad <ravenjoad@users.noreply.github.com>
