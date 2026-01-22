From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5: make build reproducible
Date: Thu, 22 Jan 2026 15:59:24 +0000
Message-ID: <482704.c3785200137@nixpkgs.nixlore.dev>
In-Reply-To: <482704@nixpkgs.nixlore.dev>
References: <482704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482704#issuecomment-3785200137
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like cmake does not respect CMAKE_HOST_SYSTEM_NAME/CMAKE_HOST_SYSTEM_VERSION set by user
adding these two line to hdf5 recipe does not help 
```
  cmakeFlags = [
    "-DCMAKE_HOST_SYSTEM_NAME=Linux"
    "-DCMAKE_HOST_SYSTEM_VERSION=6.18"
  ]
```
outputs libhdf5.settings looks like
```
         HDF5 Version: 1.14.6
        Configured on: 1980-01-01
        Configured by: Unix Makefiles
          Host system: Linux-6.12.61
    Uname information: Linux
             Byte sex: little-endian
   Installation point: /nix/store/g9djx0m09srqhmw3py1pl1p29srxv9ha-hdf5-cpp-1.14.6
```
