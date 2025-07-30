From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Building MSVC software natively
Date: Wed, 30 Jul 2025 21:20:30 +0000
Message-ID: <429679.c3137858912@nixpkgs.nixlore.dev>
In-Reply-To: <429679@nixpkgs.nixlore.dev>
References: <429679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429679#issuecomment-3137858912
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other considerations:

- Currently we plan on relying on [xwin ](https://github.com/Jake-Shadle/xwin/) for downloading, unpacking, and "splatting" files. This is very coarse grained. We have a single FOD for the entire CRT+SDK. Each MSVC SDK manifest includes the sha256 for several MSI and VSIX files. For example, `Microsoft.VC.14.44.17.14`:

| Name                                               | Target | Variant | Download Size | Install Size |
|----------------------------------------------------|--------|---------|---------------|--------------|
|     Microsoft.VC.14.44.17.14.CRT.Headers.base.vsix |        |         | 2.03 MiB      | 14.14 MiB    |
| Microsoft.VC.14.44.17.14.CRT.x86.Desktop.base.vsix | x86    | desktop | 84.79 MiB     | 353.63 MiB   |
|   Microsoft.VC.14.44.17.14.CRT.x86.Store.base.vsix | x86    | store   | 26.24 MiB     | 87.52 MiB    |
|                    Win11SDK_10.0.26100_headers.msi |        |         | 772.00 KiB    | 0 B          |
|                Win11SDK_10.0.26100_uap_headers.msi |        |         | 484.00 KiB    | 0 B          |
|              Win11SDK_10.0.26100_store_headers.msi |        | store   | 1.00 MiB      | 0 B          |
|   Win11SDK_10.0.26100_store_headers_onecoreuap.msi |        | store   | 460.00 KiB    | 0 B          |
|                   Win11SDK_10.0.26100_libs_x86.msi | x86    |         | 516.00 KiB    | 0 B          |
|                 Win11SDK_10.0.26100_store_libs.msi |        |         | 516.00 KiB    | 0 B          |
|                                           ucrt.msi |        |         | 396.00 KiB    | 0 B          |
|                                              Total |        |         | 117.13 MiB    | 455.30 MiB   |

Each other those could be in their own FOD. One issue is that each MSI file has [Cabinet files](https://en.wikipedia.org/wiki/Cabinet_(file_format)) associated with them, and they are not in the manifest [but rather the URL & hashes of the cabinet files are in the MSI files themselves](https://github.com/Jake-Shadle/xwin/blob/8ca8273151dc2c42b08616a316daa6ae417f997b/src/download.rs#L82-L100).

Then xwin could just be used for the unpacking and splatting.
