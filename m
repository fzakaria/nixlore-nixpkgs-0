From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.harlequin-odbc: init at 0.4.0 and add flag
Date: Sat, 03 Oct 2026 03:38:26 +0000
Message-ID: <527799.rc4171547343@nixpkgs.nixlore.dev>
In-Reply-To: <527799.patch.dcddc57e1545@nixpkgs.nixlore.dev>
References: <527799@nixpkgs.nixlore.dev> <527799.patch.dcddc57e1545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527799#discussion_r4171547343
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/harlequin-odbc/default.nix b/pkgs/development/python-modules/harlequin-odbc/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildPythonPackage,
> +  fetchPypi,
> +  pythonAtLeast,
> +  hatchling,
> +  duckdb,
> +  pyodbc,
> +}:
> +buildPythonPackage rec {

It's better to avoid the `rec` here. Using finalAttrs instead.

Like: 

```nix
buildPythonPackage (finalAttrs: {
 pname = "harlequin-odbc";
  version = "0.4.0";
  pyproject = true;

  src = fetchPypi {
    pname = "harlequin_odbc";
    version = finalAttrs.version;
    hash = "sha256-mDVsXrqswj2v814WXUSQ4eoQ3FkfqcsIJPQScrOdE/A=";
  };

  build-system = [
    hatchling
  ];

  dependencies = [
    pyodbc
  ]
  ++ lib.optional (pythonAtLeast "3.14") duckdb;

  doCheck = false;
  pythonRemoveDeps = [
    "harlequin"
  ];

  meta = {
    description = "A Harlequin adapter for ODBC drivers.";
    homepage = "https://pypi.org/project/harlequin-odbc/";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ c4patino ];
  };
})
```
