From: "MaxwellDupre" <MaxwellDupre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vtk-9.5.2
Date: Sun, 19 Jul 2026 09:01:07 +0000
Message-ID: <542757.c5015125818@nixpkgs.nixlore.dev>
In-Reply-To: <542757@nixpkgs.nixlore.dev>
References: <542757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542757#issuecomment-5015125818
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is the same but cant build on my machine:
       > /build/source/vendor/eigen/Eigen/src/SVD/SVDBase.h:154:15: warning: 'svd.Eigen::JacobiSVD<Eigen::Matrix<double, 3, 3, 0, 3, 3>, 2>::<unnamed>.Eigen::SVDBase<Eigen::JacobiSVD<Eigen::Matrix<double, 3, 3>, 2> >::m_nonzeroSingularValues' may be used uninitialized [-Wmaybe-uninitialized]
       >   154 |     Index i = m_nonzeroSingularValues-1;
       >       |               ^~~~~~~~~~~~~~~~~~~~~~~
       > /build/source/pdal/private/MathUtils.cpp: In function 'uint8_t pdal::math::computeRank(const pdal::PointView&, const pdal::PointIdList&, double)':
       > /build/source/pdal/private/MathUtils.cpp:201:25: note: 'svd' declared here
       >   201 |     JacobiSVD<Matrix3d> svd(B);
       >       |                         ^~~
       > make[1]: *** [CMakeFiles/Makefile2:1052: CMakeFiles/pdalcpp.dir/all] Error 2
       > make: *** [Makefile:166: all] Error 2
       For full logs, run:
         nix log /nix/store/psxg4qf52s9k29bln3m4zv2dkf73akz1-pdal-2.9.3.drv
error: Cannot build '/nix/store/i2mnzsw5pn6vz36vick4kinqmgki1mcz-vtk-9.5.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dz5apsybxawai8yizfv5lcd4kgpqkyk2-vtk-9.5.2
