From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] triangle: init at 1.6
Date: Thu, 12 Mar 2026 16:58:47 +0000
Message-ID: <497588.c4048409547@nixpkgs.nixlore.dev>
In-Reply-To: <497588@nixpkgs.nixlore.dev>
References: <497588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497588#issuecomment-4048409547
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hesiod

femoctave does not use Triangle as a library.
It uses it as a binary on the path.
This is from their documentation
[FEMdoc.pdf](https://github.com/AndreasStahel/FEMoctave/blob/master/doc/FEMdoc.pdf) p. 103:
```
4.18 External programs
• Triangle: To construct nonuniform triangular meshes FEMoctave uses an external program. On Debian/Ubuntu based
systems install the package triangle-bin . The source code is not distributed with FEMoctave, due to copyright
worries. Find it on the web at www.cs.cmu.edu/∼quake/triangle.html. Here are instructions on how to install Triangle
on a Linux system:
– Download the zip file at http://www.netlib.org/voronoi/triangle.zip . Create a directory triangle and copy
thefile triangle.zip into that directory.
– In that directory apply the following commands in a terminal.
unzip triangle.zip
make
sudo cp triangle /usr/local/bin/
Now triangle is available on your system and can be used by FEMoctave.
```
I have uploaded femoctave to this PR.
To test femoctave with Triangle use 
```shell
NIXPKGS_ALLOW_UNFREE=1 nix shell --impure --expr 'with import ./. {}; octave.withPackages (p: with p; [ (femoctave.override { withTriangle = true; }) ])' --command octave --eval "pkg load femoctave; \
Mesh = CreateMeshTriangle('/tmp/nix_test', [0,0,-1; 1,0,-2; 1,1,-1; 0,1,-2], 0.05);"
```
Or without
```
nix shell --impure --expr 'with import ./. {}; octave.withPackages (p: with p; [ femoctave ])' --command octave --eval "pkg load femoctave; \
Mesh = CreateMeshTriangle('/tmp/nix_test', [0,0,-1; 1,0,-2; 1,1,-1; 0,1,-2], 0.05);"

sh: line 1: triangle: command not found
error: fscanf: invalid stream number = -1
error: called from
    ReadMeshTriangle at line 61 column 1
    CreateMeshTriangle at line 239 column 5
```
We can remove the library part of Triangle, but I cannot see the harm in it.
