From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {electron-source.electron_39,electron_39-bin,electron-chromedriver_39}: init at 39.0.0
Date: Sat, 01 Nov 2025 19:56:34 +0000
Message-ID: <456415.c3476747060@nixpkgs.nixlore.dev>
In-Reply-To: <456415@nixpkgs.nixlore.dev>
References: <456415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456415#issuecomment-3476747060
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
FAILED: [code=1] obj/electron/electron_lib/pdf_viewer_private_api.o 
clang++ -MD -MF obj/electron/electron_lib/pdf_viewer_private_api.o.d -DBLINK_MOJO_IMPL=1 -DV8_DEPRECATION_WARNINGS -DGDK_DISABLE_DEPRECATION_WARNINGS -DGLIB_DISABLE_DEPRECATION_WARNINGS -DALLOW_RUNTIME_CONFIGURABLE_KEY_STORAGE -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D_FORTIFY_SOURCE=2 -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -DNO_UNWIND_TABLES -D>
In file included from ../../electron/shell/browser/extensions/api/pdf_viewer_private/pdf_viewer_private_api.cc:29:
In file included from ../../chrome/browser/save_to_drive/save_to_drive_flow.h:14:
../../content/public/browser/document_user_data.h:104:21: error: no matching constructor for initialization of 'save_to_drive::SaveToDriveFlow'
  104 |       T* data = new T(rfh, std::forward<Args>(args)...);
      |                     ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../../electron/shell/browser/extensions/api/pdf_viewer_private/pdf_viewer_private_api.cc:181:35: note: in instantiation of function template specialization 'content::DocumentUserData<save_to_drive::SaveToDriveFlow>::CreateForCurrentDocument<std::unique_ptr<save_to_drive::SaveToDriveEventDispatcher>, std::unique_ptr<save_to_drive::PDFContentReader>>' requested here
  181 |   save_to_drive::SaveToDriveFlow::CreateForCurrentDocument(
      |                                   ^
../../chrome/browser/save_to_drive/save_to_drive_flow.h:60:3: note: candidate constructor not viable: requires 1 argument, but 3 were provided
   60 |   SaveToDriveFlow(const SaveToDriveFlow&) = delete;
      |   ^               ~~~~~~~~~~~~~~~~~~~~~~
../../chrome/browser/save_to_drive/save_to_drive_flow.h:91:3: note: candidate constructor not viable: requires 5 arguments, but 3 were provided
   91 |   SaveToDriveFlow(content::RenderFrameHost* render_frame_host,
      |   ^               ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   92 |                   std::unique_ptr<SaveToDriveEventDispatcher> event_dispatcher,
      |                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   93 |                   std::unique_ptr<ContentReader> content_reader,
      |                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   94 |                   std::unique_ptr<AccountChooser> account_chooser,
      |                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   95 |                   HatsService* hats_service);
      |                   ~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.

```
