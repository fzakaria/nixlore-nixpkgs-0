From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curlMinimal: 8.14.1 -> 8.16.0
Date: Thu, 18 Sep 2025 13:24:42 +0000
Message-ID: <425701.r3239727845@nixpkgs.nixlore.dev>
In-Reply-To: <425701@nixpkgs.nixlore.dev>
References: <425701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425701#pullrequestreview-3239727845
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This breaks cmake build, so you can't even build `curl`.
```
In file included from /build/cmake-3.31.7/Utilities/cm3p/curl/curl.h:8,
                 from /build/cmake-3.31.7/Source/CTest/cmCTestCurl.h:12,
                 from /build/cmake-3.31.7/Source/CTest/cmCTestCurl.cxx:3:
/build/cmake-3.31.7/Source/CTest/cmCTestCurl.cxx: In member function 'void cmCTestCurl::SetProxyType()':
/build/cmake-3.31.7/Source/CTest/cmCTestCurl.cxx:267:25: error: invalid conversion from 'long int' to 'curl_proxytype' [-fpermissive]
  267 |   this->HTTPProxyType = CURLPROXY_HTTP;
      |                         ^~~~~~~~~~~~~~
      |                         |
      |                         long int
```
