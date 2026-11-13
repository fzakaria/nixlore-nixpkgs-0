From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] xtb/Grimme updates
Date: Fri, 13 Nov 2026 14:03:10 +0000
Message-ID: <585531.c6855180613@nixpkgs.nixlore.dev>
In-Reply-To: <585531@nixpkgs.nixlore.dev>
References: <585531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585531#issuecomment-6855180613
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One small flaw remains: tblite's MPI support doesn't work yet. The issue is, that the scalapack pkg-config file states `Requires: mpi blas lapack`. However, the MPI implementations OpenMPI, MVAPICH and MPICH all ship no `mpi.pc` but `ompi.pc`, `mvapich.pc` and `mpich.pc`. The correct fix would likely be to symlink those implementation-specific files to `mpi.pc`. I would rather do this in a separate PR, though. I just wonder that this issue didn't came up with scalapack before.
