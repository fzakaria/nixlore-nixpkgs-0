From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assetripper: init at 1.3.0
Date: Thu, 31 Jul 2025 07:08:46 +0000
Message-ID: <427561.c3138802642@nixpkgs.nixlore.dev>
In-Reply-To: <427561@nixpkgs.nixlore.dev>
References: <427561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427561#issuecomment-3138802642
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When importing an APK file instead of a directory, it raises error:

```
System.IO.IOException: Read-only file system : '/nix/store/hcl1iq9rqdz6hh5l243gragpkcksgmz9-assetripper-1.3.0/lib/assetripper/temp'
   at System.IO.FileSystem.CreateParentsAndDirectory(String fullPath, UnixFileMode unixCreateMode)
   at System.IO.FileSystem.CreateDirectory(String fullPath, UnixFileMode unixCreateMode)
   at System.IO.Directory.CreateDirectory(String path)
   at AssetRipper.IO.Files.Utils.TemporaryFileStorage.CreateTemporaryFolder() in /build/source/Source/AssetRipper.IO.Files/Utils/TemporaryFileStorage.cs:line 33
   at AssetRipper.Import.Structure.ZipExtractor.ExtractZip(String zipFilePath) in /build/source/Source/AssetRipper.Import/Structure/ZipExtractor.cs:line 53
   at AssetRipper.Import.Structure.ZipExtractor.Process(IEnumerable`1 paths) in /build/source/Source/AssetRipper.Import/Structure/ZipExtractor.cs:line 32
   at AssetRipper.Import.Structure.GameStructure.Load(IEnumerable`1 paths, CoreConfiguration configuration) in /build/source/Source/AssetRipper.Import/Structure/GameStructure.cs:line 50
   at AssetRipper.Export.UnityProjects.ExportHandler.Load(IReadOnlyList`1 paths) in /build/source/Source/AssetRipper.Export.UnityProjects/ExportHandler.cs:line 41
   at AssetRipper.Export.UnityProjects.ExportHandler.LoadAndProcess(IReadOnlyList`1 paths) in /build/source/Source/AssetRipper.Export.UnityProjects/ExportHandler.cs:line 142
   at AssetRipper.GUI.Web.GameFileLoader.LoadAndProcess(IReadOnlyList`1 paths) in /build/source/Source/AssetRipper.GUI.Web/GameFileLoader.cs:line 46
   at AssetRipper.GUI.Web.Pages.Commands.LoadFolder.AssetRipper.GUI.Web.Pages.ICommand.Execute(HttpRequest request) in /build/source/Source/AssetRipper.GUI.Web/Pages/Commands.cs:line 84
   at AssetRipper.GUI.Web.Pages.Commands.HandleCommand[T](HttpContext context) in /build/source/Source/AssetRipper.GUI.Web/Pages/Commands.cs:line 165
   at Swashbuckle.AspNetCore.SwaggerUI.SwaggerUIMiddleware.Invoke(HttpContext httpContext)
   at AssetRipper.GUI.Web.ErrorHandlingMiddleware.InvokeAsync(HttpContext context, RequestDelegate next) in /build/source/Source/AssetRipper.GUI.Web/ErrorHandlingMiddleware.cs:line 12
```
