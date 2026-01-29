From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5_2: init at 2.2.0
Date: Thu, 29 Jan 2026 14:06:56 +0000
Message-ID: <482818.c3817912823@nixpkgs.nixlore.dev>
In-Reply-To: <482818@nixpkgs.nixlore.dev>
References: <482818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482818#issuecomment-3817912823
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qbisi I would not say the existing versions are "in a mess". They could need some cleaning up, yes, but I am not sure if it is worth the effort. 
From my experience, it may take a few months until gdal and h5py are up to speed with HDF5-2.0. 
At that point I would evaluate if we can remove HDF5-1.14 completely and get the remaining consumers, which have trouble with 2.0, patched. 

I am, in general, in favor of having only one version of a package around. However, in this case, 2.0 is interesting to have around in parallel because it finally has native support for complex numbers (and resolves the open CVEs). At the same time, I would rather not cause a mass breakage by just upgrading to 2.0. The packages relying HDF5-1.14 are essential for a lot of people.
