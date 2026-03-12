From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdcm: 3.2.2 -> 3.2.6
Date: Thu, 12 Mar 2026 03:35:57 +0000
Message-ID: <499135.patch.36ba49d58972@nixpkgs.nixlore.dev>
In-Reply-To: <499135@nixpkgs.nixlore.dev>
References: <499135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499135/commits/36ba49d58972140f696663e0c3a7a820c350546d
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...ylosslessarray-in-TestTransferSyntax.patch |  14 --
 .../gd/gdcm/fix-vtk-deprecated-api.patch      | 184 ------------------
 pkgs/by-name/gd/gdcm/package.nix              |  12 +-
 3 files changed, 2 insertions(+), 208 deletions(-)
 delete mode 100644 pkgs/by-name/gd/gdcm/add-missing-losslylosslessarray-in-TestTransferSyntax.patch
 delete mode 100644 pkgs/by-name/gd/gdcm/fix-vtk-deprecated-api.patch

diff --git a/pkgs/by-name/gd/gdcm/add-missing-losslylosslessarray-in-TestTransferSyntax.patch b/pkgs/by-name/gd/gdcm/add-missing-losslylosslessarray-in-TestTransferSyntax.patch
deleted file mode 100644
index a3701135c510..000000000000
--- a/pkgs/by-name/gd/gdcm/add-missing-losslylosslessarray-in-TestTransferSyntax.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/Testing/Source/DataStructureAndEncodingDefinition/Cxx/TestTransferSyntax.cxx b/Testing/Source/DataStructureAndEncodingDefinition/Cxx/TestTransferSyntax.cxx
-index 7ad350d..6f962ce 100644
---- a/Testing/Source/DataStructureAndEncodingDefinition/Cxx/TestTransferSyntax.cxx
-+++ b/Testing/Source/DataStructureAndEncodingDefinition/Cxx/TestTransferSyntax.cxx
-@@ -43,6 +43,9 @@ static const int losslylosslessarray[][3] = {
-     { 1, 0, 1 }, //    MPEG2MainProfileHighLevel
-     { 1, 0, 1 }, //    MPEG4AVCH264HighProfileLevel4_1
-     { 1, 0, 1 }, //    MPEG4AVCH264BDcompatibleHighProfileLevel4_1
-+    { 0, 1, 1 }, //    HTJ2KLossless
-+    { 0, 1, 1 }, //    HTJ2KRPCLLossless
-+    { 1, 0, 1 }, //    HTJ2K
- };
- 
- static int TestTransferSyntaxAll()
diff --git a/pkgs/by-name/gd/gdcm/fix-vtk-deprecated-api.patch b/pkgs/by-name/gd/gdcm/fix-vtk-deprecated-api.patch
deleted file mode 100644
index 211226895054..000000000000
--- a/pkgs/by-name/gd/gdcm/fix-vtk-deprecated-api.patch
+++ /dev/null
@@ -1,184 +0,0 @@
-diff --git a/Utilities/VTK/Applications/gdcm2vtk.cxx b/Utilities/VTK/Applications/gdcm2vtk.cxx
-index 344aec0df..c1cd4b43d 100644
---- a/Utilities/VTK/Applications/gdcm2vtk.cxx
-+++ b/Utilities/VTK/Applications/gdcm2vtk.cxx
-@@ -498,7 +498,7 @@ int main(int argc, char *argv[])
-     {
-     imgreader->SetFileLowerLeft( lowerleft );
-     if( names->GetNumberOfValues() == 1 )
--      imgreader->SetFileName( names->GetValue(0) );
-+      imgreader->SetFileName( names->GetValue(0).c_str() );
-     else
-       imgreader->SetFileNames(names);
-     imgreader->Update();
-diff --git a/Utilities/VTK/Applications/gdcmviewer.cxx b/Utilities/VTK/Applications/gdcmviewer.cxx
-index 3ed4778f8..58236a6a5 100644
---- a/Utilities/VTK/Applications/gdcmviewer.cxx
-+++ b/Utilities/VTK/Applications/gdcmviewer.cxx
-@@ -321,7 +321,7 @@ void ExecuteViewer(TViewer *viewer, vtkStringArray *filenames)
-   vtkGDCMImageReader *reader = vtkGDCMImageReader::New();
-   if( filenames->GetSize() == 1 ) // Backward compatible...
-     {
--    reader->SetFileName( filenames->GetValue(0) );
-+    reader->SetFileName( filenames->GetValue(0).c_str() );
-     }
-   else
-     {
-diff --git a/Utilities/VTK/Testing/Cxx/TestvtkGDCMImageWriter2.cxx b/Utilities/VTK/Testing/Cxx/TestvtkGDCMImageWriter2.cxx
-index fa1d7d895..00d9f3845 100644
---- a/Utilities/VTK/Testing/Cxx/TestvtkGDCMImageWriter2.cxx
-+++ b/Utilities/VTK/Testing/Cxx/TestvtkGDCMImageWriter2.cxx
-@@ -113,7 +113,7 @@ int TestvtkGDCMImageWrite2(const char *filename, bool verbose = false)
-     // Need to check we can still read those files back:
-     for(int file=0; file<filenames->GetNumberOfValues(); ++file)
-       {
--      const char *fname = filenames->GetValue(file);
-+      const char *fname = filenames->GetValue(file).c_str();
-       gdcm::ImageReader r;
-       //r.SetFileName( gdcmfile.c_str() );
-       r.SetFileName( fname );
-diff --git a/Utilities/VTK/Testing/Cxx/TestvtkGDCMThreadedImageReader.cxx b/Utilities/VTK/Testing/Cxx/TestvtkGDCMThreadedImageReader.cxx
-index 8b253ec83..1c83ed417 100644
---- a/Utilities/VTK/Testing/Cxx/TestvtkGDCMThreadedImageReader.cxx
-+++ b/Utilities/VTK/Testing/Cxx/TestvtkGDCMThreadedImageReader.cxx
-@@ -170,7 +170,7 @@ int TestvtkGDCMThreadedImageRead(const char *filename, bool verbose = false)
-     assert( sarray->GetNumberOfValues() == (int)nfiles );
-     reader->SetFileNames( sarray );
-     sarray->Delete();
--    refimage = sarray->GetValue( 0 ); // Ok since sarray is ref count
-+    refimage = sarray->GetValue( 0 ).c_str(); // Ok since sarray is ref count
-     }
-   else
-     {
-diff --git a/Utilities/VTK/Testing/Cxx/TestvtkGDCMThreadedImageReader2.cxx b/Utilities/VTK/Testing/Cxx/TestvtkGDCMThreadedImageReader2.cxx
-index 5151893e8..22dd4fd57 100644
---- a/Utilities/VTK/Testing/Cxx/TestvtkGDCMThreadedImageReader2.cxx
-+++ b/Utilities/VTK/Testing/Cxx/TestvtkGDCMThreadedImageReader2.cxx
-@@ -160,7 +160,7 @@ int TestvtkGDCMThreadedImageRead2(const char *filename, bool verbose = false)
-     assert( sarray->GetNumberOfValues() == (int)nfiles );
-     reader->SetFileNames( sarray );
-     sarray->Delete();
--    refimage = sarray->GetValue( 0 ); // Ok since sarray is ref count
-+    refimage = sarray->GetValue( 0 ).c_str(); // Ok since sarray is ref count
-     }
-   else
-     {
-diff --git a/Utilities/VTK/vtkGDCMImageReader.cxx b/Utilities/VTK/vtkGDCMImageReader.cxx
-index c62034300..463c3879b 100644
---- a/Utilities/VTK/vtkGDCMImageReader.cxx
-+++ b/Utilities/VTK/vtkGDCMImageReader.cxx
-@@ -608,7 +608,7 @@ ComputePixelTypeFromFiles(const char *inputfilename, vtkStringArray *filenames,
-     // FIXME a gdcm::Scanner would be much faster here:
-     for(int i = 0; i < filenames->GetNumberOfValues(); ++i )
-       {
--      const char *filename = filenames->GetValue( i );
-+      const char *filename = filenames->GetValue( i ).c_str();
-       gdcm::ImageReader reader;
-       reader.SetFileName( filename );
-       if( !reader.Read() )
-@@ -703,7 +703,7 @@ int vtkGDCMImageReader::RequestInformationCompat()
-     }
-   else if ( this->FileNames && this->FileNames->GetNumberOfValues() > 0 )
-     {
--    filename = this->FileNames->GetValue( 0 );
-+    filename = this->FileNames->GetValue( 0 ).c_str();
-     }
-   else
-     {
-@@ -1459,7 +1459,7 @@ int vtkGDCMImageReader::RequestDataCompat()
-     for(int j = dext[4]; !this->AbortExecute && j <= dext[5]; ++j)
-       {
-       assert( j >= 0 && j <= this->FileNames->GetNumberOfValues() );
--      const char *filename = this->FileNames->GetValue( j );
-+      const char *filename = this->FileNames->GetValue( j ).c_str();
-       int load = this->LoadSingleFile( filename, pointer, len );
-       if( !load )
-         {
-diff --git a/Utilities/VTK/vtkGDCMImageReader2.cxx b/Utilities/VTK/vtkGDCMImageReader2.cxx
-index 266c1270a..4976f0190 100644
---- a/Utilities/VTK/vtkGDCMImageReader2.cxx
-+++ b/Utilities/VTK/vtkGDCMImageReader2.cxx
-@@ -388,7 +388,7 @@ ComputePixelTypeFromFiles(const char *inputfilename, vtkStringArray *filenames,
-     // FIXME a gdcm::Scanner would be much faster here:
-     for(int i = 0; i < filenames->GetNumberOfValues(); ++i )
-       {
--      const char *filename = filenames->GetValue( i );
-+      const char *filename = filenames->GetValue( i ).c_str();
-       gdcm::ImageReader reader;
-       reader.SetFileName( filename );
-       if( !reader.Read() )
-@@ -480,7 +480,7 @@ int vtkGDCMImageReader2::RequestInformationCompat()
-     }
-   else if ( this->FileNames && this->FileNames->GetNumberOfValues() > 0 )
-     {
--    filename = this->FileNames->GetValue( 0 );
-+    filename = this->FileNames->GetValue( 0 ).c_str();
-     }
-   else
-     {
-@@ -1177,7 +1177,7 @@ int vtkGDCMImageReader2::RequestDataCompat()
-     for(int j = outExt[4]; !this->AbortExecute && j <= outExt[5]; ++j)
-       {
-       assert( j >= 0 && j <= this->FileNames->GetNumberOfValues() );
--      const char *filename = this->FileNames->GetValue( j );
-+      const char *filename = this->FileNames->GetValue( j ).c_str();
-       int load = this->LoadSingleFile( filename, pointer, len );
-       vtkDebugMacro( "LoadSingleFile: " << filename );
-       if( !load )
-diff --git a/Utilities/VTK/vtkGDCMImageWriter.cxx b/Utilities/VTK/vtkGDCMImageWriter.cxx
-index 37e1245a5..e723d15b7 100644
---- a/Utilities/VTK/vtkGDCMImageWriter.cxx
-+++ b/Utilities/VTK/vtkGDCMImageWriter.cxx
-@@ -255,7 +255,7 @@ int vtkGDCMImageWriter::RequestData(
- {
-   if( this->FileNames->GetNumberOfValues() )
-     {
--    const char *filename = this->FileNames->GetValue(0);
-+    const char *filename = this->FileNames->GetValue(0).c_str();
-     return const_cast<char*>(filename);
-     }
-   return this->Superclass::GetFileName();
-@@ -1148,7 +1148,7 @@ int vtkGDCMImageWriter::WriteGDCMData(vtkImageData *data, int timeStep)
-   if( this->FileNames->GetNumberOfValues() )
-     {
-     //int n = this->FileNames->GetNumberOfValues();
--    filename = this->FileNames->GetValue(k);
-+    filename = this->FileNames->GetValue(k).c_str();
-     }
-   else
-     {
-diff --git a/Utilities/VTK/vtkGDCMThreadedImageReader.cxx b/Utilities/VTK/vtkGDCMThreadedImageReader.cxx
-index d50a3fee2..c531b8854 100644
---- a/Utilities/VTK/vtkGDCMThreadedImageReader.cxx
-+++ b/Utilities/VTK/vtkGDCMThreadedImageReader.cxx
-@@ -592,7 +592,7 @@ void vtkGDCMThreadedImageReader::RequestDataCompat()
-     const char **filenames = new const char* [ nfiles ];
-     for(unsigned int i = 0; i < nfiles; ++i)
-       {
--      filenames[i] = this->FileNames->GetValue( i );
-+      filenames[i] = this->FileNames->GetValue( i ).c_str();
-       //std::cerr << filenames[i] << std::endl;
-       }
-     ReadFiles((unsigned int)nfiles, filenames);
-diff --git a/Utilities/VTK/vtkGDCMThreadedImageReader2.cxx b/Utilities/VTK/vtkGDCMThreadedImageReader2.cxx
-index 2e6a2e932..72ce6453c 100644
---- a/Utilities/VTK/vtkGDCMThreadedImageReader2.cxx
-+++ b/Utilities/VTK/vtkGDCMThreadedImageReader2.cxx
-@@ -71,7 +71,7 @@ vtkGDCMThreadedImageReader2::~vtkGDCMThreadedImageReader2()
- //----------------------------------------------------------------------------
- const char *vtkGDCMThreadedImageReader2::GetFileName(int i)
- {
--  return this->FileNames->GetValue( i );
-+  return this->FileNames->GetValue( i ).c_str();
- }
- 
- //----------------------------------------------------------------------------
-@@ -106,7 +106,7 @@ void vtkGDCMThreadedImageReader2Execute(vtkGDCMThreadedImageReader2 *self,
-   for( int i = outExt[4]; i <= outExt[5] && i < maxfiles; ++i )
-     {
-     assert( i < maxfiles );
--    const char *filename = self->GetFileNames()->GetValue( i );
-+    const char *filename = self->GetFileNames()->GetValue( i ).c_str();
-     //ReadOneFile( filename );
-     //outData->GetPointData()->GetScalars()->SetName("GDCMImage");
- 
diff --git a/pkgs/by-name/gd/gdcm/package.nix b/pkgs/by-name/gd/gdcm/package.nix
index e2241dfa9340..731f569d38b4 100644
--- a/pkgs/by-name/gd/gdcm/package.nix
+++ b/pkgs/by-name/gd/gdcm/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   cmake,
   enableVTK ? true,
   vtk,
@@ -20,22 +19,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = if enablePython then "python-gdcm" else "gdcm";
-  version = "3.2.2";
+  version = "3.2.6";
 
   src = fetchFromGitHub {
     owner = "malaterre";
     repo = "GDCM";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iUJrXcVHdCmL5atm6in4KvgPXbYmAYFxM6TGoZeY9EE=";
+    hash = "sha256-8ZNq89a369mm/hPe0tywo4Tqzt65Xhb0pbEguy8CSsA=";
   };
 
-  patches = [
-    ./add-missing-losslylosslessarray-in-TestTransferSyntax.patch
-    # Fix vtk deprecated api, See https://docs.vtk.org/en/latest/release_details/9.3.html#id13.
-    # Upstream mailing list: https://sourceforge.net/p/gdcm/mailman/message/59197515.
-    ./fix-vtk-deprecated-api.patch
-  ];
-
   cmakeFlags = [
     "-DGDCM_BUILD_APPLICATIONS=ON"
     "-DGDCM_BUILD_SHARED_LIBS=ON"
