From: "eduardz1" <eduardz1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vtk
Date: Thu, 23 Jul 2026 08:46:57 +0000
Message-ID: <544811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544811
X-GitHub-Login: eduardz1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

The issue stems from trying to add `paraview` to the packages.

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
[ 40%] Building CXX object Filters/Core/CMakeFiles/FiltersCore.dir/vtkFlyingEdgesPlaneCutter.cxx.o
/build/VTK-9.5.2/IO/GDAL/vtkGDALRasterReader.cxx: In member function 'void vtkGDALRasterReader::vtkGDALRasterReaderInternal::ReadMetaData(const std::string&)':
/build/VTK-9.5.2/IO/GDAL/vtkGDALRasterReader.cxx:185:43: error: invalid conversion from 'CSLConstList' {aka 'const char* const*'} to 'char**' [-fpermissive]
  185 |     char** papszMetaData = GDALGetMetadata(this->GDALData, nullptr);
      |                            ~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~
      |                                           |
      |                                           CSLConstList {aka const char* const*}
/build/VTK-9.5.2/IO/GDAL/vtkGDALRasterReader.cxx: In member function 'std::vector<std::__cxx11::basic_string<char> > vtkGDALRasterReader::GetDomainMetaData(const std::string&)':
/build/VTK-9.5.2/IO/GDAL/vtkGDALRasterReader.cxx:881:41: error: invalid conversion from 'CSLConstList' {aka 'const char* const*'} to 'char**' [-fpermissive]
  881 |   char** papszMetadata = GDALGetMetadata(this->Impl->GDALData, domain.c_str());
      |                          ~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                         |
      |                                         CSLConstList {aka const char* const*}
[ 40%] Building CXX object CMakeFiles/vtkIOImagePython.dir/CMakeFiles/vtkIOImagePythonPython/vtkIOImagePythonInit.cxx.o
make[2]: *** [IO/GDAL/CMakeFiles/IOGDAL.dir/build.make:93: IO/GDAL/CMakeFiles/IOGDAL.dir/vtkGDALRasterReader.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:33275: IO/GDAL/CMakeFiles/IOGDAL.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.4-cachyos, NixOS, 26.11 (Zokor), 26.11.20260719.241313f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/7j1q60m17gf95k3s0gk2qvjqygnp1q36-source`

### Notify maintainers

@qbisi

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544811
