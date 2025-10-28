From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhhyou-plugins: init at 0.67.0
Date: Tue, 28 Oct 2025 12:06:28 +0000
Message-ID: <456155.rc2469334112@nixpkgs.nixlore.dev>
In-Reply-To: <456155.rc2469060179@nixpkgs.nixlore.dev>
References: <456155@nixpkgs.nixlore.dev> <456155.rc2469060179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456155#discussion_r2469334112
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uh/uhhyou-plugins/package.nix b/pkgs/by-name/uh/uhhyou-plugins/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    libXcursor
> +    pango
> +    gtkmm3
> +    sqlite
> +  ];
> +
> +  postPatch = ''
> +    patch -p1 -d lib/vst3sdk/vstgui4/ < ${./cairographicscontext.patch}

Thanks for the review.
I've implemented all your feedback, but was unable to get this working.
I tried (among other things):
```nix
  patches = [
    (fetchpatch {
      url = "https://raw.githubusercontent.com/ryukau/VSTPlugins/master/ci/linux_patch/cairographicscontext.patch";
      hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
      stripLen = 1;
      relative = "lib/vst3sdk/vstgui4";
    })
  ];
```
I got:
```
❯ nix profile --show-trace add -f $NIXPKGS uhhyou-plugins --print-build-logs
cairographicscontext.patch>
cairographicscontext.patch> trying https://raw.githubusercontent.com/ryukau/VSTPlugins/master/ci/linux_patch/cairographicscontext.patch
cairographicscontext.patch>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
cairographicscontext.patch>                                  Dload  Upload   Total   Spent    Left  Speed
cairographicscontext.patch> 100  3127  100  3127    0     0  46948      0 --:--:-- --:--:-- --:--:-- 47378
cairographicscontext.patch> error: Normalized patch '/build/patch' is empty (while the fetched file was not)!
cairographicscontext.patch> Did you maybe fetch a HTML representation of a patch instead of a raw patch?
cairographicscontext.patch> Fetched file was:
cairographicscontext.patch> diff --git a/vstgui/lib/platform/linux/cairographicscontext.cpp b/vstgui/lib/platform/linux/cairographicscontext.cpp
cairographicscontext.patch> index d7d7a7c4..4cdcc638 100644
cairographicscontext.patch> --- a/vstgui/lib/platform/linux/cairographicscontext.cpp
cairographicscontext.patch> +++ b/vstgui/lib/platform/linux/cairographicscontext.cpp
cairographicscontext.patch> @@ -46,16 +46,14 @@ struct CairoGraphicsDeviceFactory::Impl
cairographicscontext.patch>  };
cairographicscontext.patch>
cairographicscontext.patch>  //-----------------------------------------------------------------------------
cairographicscontext.patch> -CairoGraphicsDeviceFactory::CairoGraphicsDeviceFactory ()
cairographicscontext.patch> -{
cairographicscontext.patch> -       impl = std::make_unique<Impl> ();
cairographicscontext.patch> -}
cairographicscontext.patch> +CairoGraphicsDeviceFactory::CairoGraphicsDeviceFactory () { impl = std::make_unique<Impl> (); }
cairographicscontext.patch>
cairographicscontext.patch>  //-----------------------------------------------------------------------------
cairographicscontext.patch>  CairoGraphicsDeviceFactory::~CairoGraphicsDeviceFactory () noexcept = default;
cairographicscontext.patch>
cairographicscontext.patch>  //-----------------------------------------------------------------------------
cairographicscontext.patch> -PlatformGraphicsDevicePtr CairoGraphicsDeviceFactory::getDeviceForScreen (ScreenInfo::Identifier screen) const
cairographicscontext.patch> +PlatformGraphicsDevicePtr
cairographicscontext.patch> +       CairoGraphicsDeviceFactory::getDeviceForScreen (ScreenInfo::Identifier screen) const
cairographicscontext.patch>  {
cairographicscontext.patch>         if (impl->devices.empty ())
cairographicscontext.patch>         {
cairographicscontext.patch> @@ -421,15 +419,11 @@ bool CairoGraphicsDeviceContext::drawPolygon (const PointList& polygonPointList,
cairographicscontext.patch>         vstgui_assert (polygonPointList.empty () == false);
cairographicscontext.patch>         impl->doInContext ([&] () {
cairographicscontext.patch>                 bool doPixelAlign = impl->state.drawMode.integralMode ();
cairographicscontext.patch> -               auto last = polygonPointList.back ();
cairographicscontext.patch> -               if (doPixelAlign)
cairographicscontext.patch> -                       last = pixelAlign (impl->state.tm, last);
cairographicscontext.patch> -               cairo_move_to (impl->context, last.x, last.y);
cairographicscontext.patch> -               for (auto p : polygonPointList)
cairographicscontext.patch> +               auto first = polygonPointList.front ();
cairographicscontext.patch> +               cairo_move_to (impl->context, first.x, first.y);
cairographicscontext.patch> +               for (auto p = polygonPointList.begin () + 1; p != polygonPointList.end (); ++p)
cairographicscontext.patch>                 {
cairographicscontext.patch> -                       if (doPixelAlign)
cairographicscontext.patch> -                               p = pixelAlign (impl->state.tm, p);
cairographicscontext.patch> -                       cairo_line_to (impl->context, p.x, p.y);
cairographicscontext.patch> +                       cairo_line_to (impl->context, (*p).x, (*p).y);
cairographicscontext.patch>                 }
cairographicscontext.patch>                 impl->draw (drawStyle);
cairographicscontext.patch>         });
cairographicscontext.patch> @@ -468,10 +462,12 @@ bool CairoGraphicsDeviceContext::drawArc (CRect rect, double startAngle1, double
cairographicscontext.patch>                                                                                   PlatformGraphicsDrawStyle drawStyle) const
cairographicscontext.patch>  {
cairographicscontext.patch>         impl->doInContext ([&] () {
cairographicscontext.patch> +               cairo_save (impl->context);
cairographicscontext.patch>                 CPoint center = rect.getCenter ();
cairographicscontext.patch>                 cairo_translate (impl->context, center.x, center.y);
cairographicscontext.patch> -               cairo_scale (impl->context, 2.0 / rect.getWidth (), 2.0 / rect.getHeight ());
cairographicscontext.patch> -               cairo_arc (impl->context, 0, 0, 1, startAngle1, endAngle2);
cairographicscontext.patch> +               cairo_scale (impl->context, rect.getWidth () / 2.0, rect.getHeight () / 2.0);
cairographicscontext.patch> +               cairo_arc (impl->context, 0, 0, 1, startAngle1 / 180.0 * M_PI, endAngle2 / 180.0 * M_PI);
cairographicscontext.patch> +               cairo_restore (impl->context);
cairographicscontext.patch>                 impl->draw (drawStyle);
cairographicscontext.patch>         });
cairographicscontext.patch>         return true;
cairographicscontext.patch> @@ -483,7 +479,7 @@ bool CairoGraphicsDeviceContext::drawEllipse (CRect rect, PlatformGraphicsDrawSt
cairographicscontext.patch>         impl->doInContext ([&] () {
cairographicscontext.patch>                 CPoint center = rect.getCenter ();
cairographicscontext.patch>                 cairo_translate (impl->context, center.x, center.y);
cairographicscontext.patch> -               cairo_scale (impl->context, 2.0 / rect.getWidth (), 2.0 / rect.getHeight ());
cairographicscontext.patch> +               cairo_scale (impl->context, rect.getWidth () / 2.0, rect.getHeight () / 2.0);
cairographicscontext.patch>                 cairo_arc (impl->context, 0, 0, 1, 0, 2 * M_PI);
cairographicscontext.patch>                 impl->draw (drawStyle);
cairographicscontext.patch>         });
```
Would it be ok, if, instead, I do:
```nix
  postPatch = ''
    # see: https://github.com/ryukau/VSTPlugins/blob/master/build_instruction.md#linux-ubuntu
    patch -p1 -d lib/vst3sdk/vstgui4 < ${fetchurl {
      url = "https://raw.githubusercontent.com/ryukau/VSTPlugins/master/ci/linux_patch/cairographicscontext.patch";
      hash = "sha256-UkQcXsyF9q4SMGeocEdisgpH8GZork+dltS1TIG3CFc=";
    }}
    patchShebangs lib/vst3sdk/vstgui4/vstgui/uidescription/editing/createuidescdata.sh
  '';
```
